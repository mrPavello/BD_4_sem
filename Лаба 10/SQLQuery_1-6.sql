use UNIVER;



exec SP_HELPINDEX 'AUDITORIUM' 
exec SP_HELPINDEX 'AUDITORIUM_TYPE'
exec SP_HELPINDEX 'FACULTY'
exec SP_HELPINDEX 'GROUPS'
exec SP_HELPINDEX 'PROFESSION'
exec SP_HELPINDEX 'PROGRESS'
exec SP_HELPINDEX 'PULPIT'
exec SP_HELPINDEX 'STUDENT'
exec SP_HELPINDEX 'SUBJECT'
exec SP_HELPINDEX 'TEACHER'

go

create table #temp_table(id int, information varchar(50));
set nocount on;
	
declare @i int = 1;
declare @max_iterations int = 1000;

while @i <= @max_iterations
begin 
    insert into #temp_table(id, information)
    values (abs(checksum(newid())) % 3000, replicate('string ', 5)); 
    
    set @i = @i + 1;
end;

--select * from #temp_table
--order by id;


--стоимость 0,008
select * from #temp_table where id between 500 and 800;

checkpoint;
dbcc dropcleanbuffers;

create clustered index #temp_table_cl on #temp_table(id asc)

--стоимость 0,003
select * from #temp_table where id between 500 and 800; 

--drop index #temp_table_cl on #temp_table;
drop table #temp_table;

go

--task 2
create table #temp_table_2(
	id int, 
	information varchar(50), 
	created_date DATETIME DEFAULT GETDATE()
);
set nocount on;
	
declare @i int = 0;
declare @max_iterations int = 10000;

while @i <= @max_iterations
begin 
    insert into #temp_table_2(id, information)
    values (abs(checksum(newid())) % 3000, replicate('string ', 5)); 
    
    set @i = @i + 1;
end;

--select * from #temp_table
--order by id;


--стоимость 0,07
select count(*)[Количество строк] from #temp_table_2;
select * from #temp_table_2

create index #temp_table_2_nonclu on #temp_table_2(id, information)

checkpoint;
dbcc dropcleanbuffers;

--стоимость 0,07
select * 
from #temp_table_2 
where id > 2000 and created_date < cast('2025-04-19T15:42:46.997' as datetime)
order by id;
 
--стоимость 0,003
select * 
from #temp_table_2 
where id = 2000 and created_date > cast('2025-04-19T15:42:46.997' as datetime) 

drop table #temp_table_2;

go



--task 3
create table #temp_table_3(
	id int, 
	information varchar(50), 
	created_date DATETIME DEFAULT GETDATE()
);
set nocount on;
	
declare @i int = 0;
declare @max_iterations int = 10000;

while @i <= @max_iterations
begin 
    insert into #temp_table_3(id, information)
    values (abs(checksum(newid())) % 30000, replicate('string ', 5)); 
    
    set @i = @i + 1;
end;

--select * from #temp_table
--order by id;


--стоимость 0,07
select id, information 
from #temp_table_3 
where id < 2000
order by id;

create index #temp_table_3_id_x on #temp_table_3(id) include (created_date)

checkpoint;
dbcc dropcleanbuffers;

--стоимость 0,07
select id, information 
from #temp_table_3 
where id < 2000
order by id;
  
drop table #temp_table_3;

go




--task 4
create table #temp_table_4(
	id int, 
	information varchar(50), 
	created_date DATETIME DEFAULT GETDATE()
);
set nocount on;
	
declare @i int = 0;
declare @max_iterations int = 10000;

while @i <= @max_iterations
begin 
    insert into #temp_table_4(id, information)
    values (abs(checksum(newid())) % 30000, replicate('string ', 5)); 
    
    set @i = @i + 1;
end;

--select * from #temp_table
--order by id;


--стоимость 0,07
select id from #temp_table_4 where id = 2000
select id from #temp_table_4 where id > 2000 and id < 2500
select id from #temp_table_4 where id between 10000 and 15000

create index #temp_table_4_where on #temp_table_4(id) where  (id >= 10000 and id < 15000);

checkpoint;
dbcc dropcleanbuffers;

--стоимость 0,07
select id from #temp_table_4 where id = 2000
select id from #temp_table_4 where id > 2000 and id < 2500
select id from #temp_table_4 where id between 10000 and 15000  

drop table #temp_table_4;

go


--task 5
use tempdb;
go


create table #temp_table_5
(
	tkey int, 
    id int identity(1, 1),
    tf varchar(100)
);

set nocount on;
declare @iter int = 0;
while @iter < 15000
begin
	insert #temp_table_5(tkey, tf) values(floor(30000 * RAND()), replicate('string ', 10));
	set @iter += 1;
end

create index #temp_table_5_tkey on #temp_table_5(tkey)
-- фргментация
select name [индекс], avg_fragmentation_in_percent [фрагментация (%)]
from sys.dm_db_index_physical_stats(db_id(N'tempdb'),
object_id(N'#temp_table_5'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id
and ss.index_id = ii.index_id where name is not null;

insert top(10000) #temp_table_5(tkey, tf) select tkey, tf from #temp_table_5;

-- фрагментация индекса 44%
select name [индекс], avg_fragmentation_in_percent [фрагментация (%)]
from sys.dm_db_index_physical_stats(db_id(N'tempdb'),
object_id(N'#temp_table_5'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id
and ss.index_id = ii.index_id where name is not null;

-- реорганизация - фрагментация 0%
alter index #temp_table_5_tkey on #temp_table_5 reorganize

select name [индекс], avg_fragmentation_in_percent [фрагментация (%)]
from sys.dm_db_index_physical_stats(db_id(N'tempdb'),
object_id(N'#temp_table_5'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id
and ss.index_id = ii.index_id where name is not null;


-- перестройка - фрагментация 0%
alter index  #temp_table_5_tkey on #temp_table_5 rebuild with (online = off)

select name [индекс], avg_fragmentation_in_percent [фрагментация (%)]
from sys.dm_db_index_physical_stats(db_id(N'tempdb'),
object_id(N'#temp_table_5'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id
and ss.index_id = ii.index_id where name is not null;

drop index #temp_table_5_tkey on #temp_table_5

drop table #temp_table_5


go
--task 6
create table #temp_table_6
(
	tkey int, 
    id int identity(1, 1),
    tf varchar(100)
);
create nonclustered index #temp_table_6_tkey on #temp_table_6(tkey) with (fillfactor = 65)

set nocount on
declare @I int = 0
while @I < 15000
begin
	insert #temp_table_6(tkey, tf) 
	values (floor(30000 * rand()), replicate ('string ', 10));
	set @I += 1
end

select name [индекс], avg_fragmentation_in_percent [фрагментация (%)]
from sys.dm_db_index_physical_stats(db_id(N'tempdb'),
object_id(N'#temp_table_6'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id
and ss.index_id = ii.index_id where name is not null;

--обновляем данные
update top (500) #temp_table_6
set tkey = floor(30000 * rand())

--франментация после обновлений
select name [индекс], avg_fragmentation_in_percent [фрагментация (%)]
from sys.dm_db_index_physical_stats(db_id(N'tempdb'),
object_id(N'#temp_table_6'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id
and ss.index_id = ii.index_id where name is not null;


drop index #temp_table_6_TKEY on #temp_table_6
drop table #temp_table_6

