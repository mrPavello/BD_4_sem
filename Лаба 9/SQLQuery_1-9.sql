use UNIVER;

--task 1
declare 
	@a char = 's',
	@b varchar(4) = 'fold',
	@c datetime,
	@d time,
	@e int,
	@f smallint,
	@g tinyint,
	@h numeric(12,5);

set @c = getdate();
set @d = convert(time, getdate());
set @e = 2142232332;
set @f = 32444;
select
	@g = 255,
	@h = 2323232.32244;

select @a[char], @b[varchar];
print 'current time: ' + convert(varchar, @c, 120); 

--task 2
declare 
	@capacity int = (select sum(AUDITORIUM.AUDITORIUM_CAPACITY) from AUDITORIUM),
	@avg_capacity int, 
	@count_auditorium int, 
	@persent_of_auditorium decimal(5, 2),
	@total_auditorium int;

set @avg_capacity = (
	select avg(AUDITORIUM.AUDITORIUM_CAPACITY) 
	from AUDITORIUM
);
set @total_auditorium = (
	select count(*) 
	from AUDITORIUM
);
set @count_auditorium = (
	select count(*) 
	from AUDITORIUM 
	where AUDITORIUM.AUDITORIUM_CAPACITY < @avg_capacity
);
set @persent_of_auditorium = @count_auditorium * 100 / @total_auditorium;

if @capacity > 200
begin
	select 
		@capacity[Общая вместимость],
		@avg_capacity[Средняя вместимость],
		@count_auditorium[Количество аудиторий, вместимоть которых меньше средней],
		@persent_of_auditorium[Процент таких аудиторий]
end
else 
begin
	select @capacity[Общая вместимость]
end

--task 3
declare 
    @rowcount_var int = @@rowcount,
    @version_var nvarchar(128) = @@version,
    @spid_var int = @@spid,
    @error_var int = @@error,
    @servername_var nvarchar(128) = @@servername,
    @trancount_var int = @@trancount,
    @fetch_status_var int = @@fetch_status,
    @nestlevel_var int = @@nestlevel;

print '@@rowcount: ' + cast(@rowcount_var as varchar);
print '@@version: ' + @version_var;
print '@@spid: ' + cast(@spid_var as varchar);
print '@@error: ' + cast(@error_var as varchar);
print '@@servername: ' + @servername_var;
print '@@trancount: ' + cast(@trancount_var as varchar);
print '@@fetch_status: ' + cast(@fetch_status_var as varchar);
print '@@nestlevel: ' + cast(@nestlevel_var as varchar);

--task 4
declare @z float, @t float = 3, @x float = 3;

if (@t > @x) set @z = square(sin(@t))
else if (@t < @x) set @z = 4 * (@t + @x)
else if (@t = @x) set @z = 1 - exp(@x - 2)

print 'z = ' + cast(@z as nvarchar(10));
-------------------------------

declare @fio varchar(100) = 'Редько Павел Валерьевич', @result varchar(100);
set @result = (
    substring(@fio, 1, charindex(' ', @fio)) + 
    substring(@fio, charindex(' ', @fio) + 1, 1) + '.' + 
    substring(@fio, charindex(' ', @fio, charindex(' ', @fio) + 1) + 1, 1) + '.'
);
print @result;
-------------------------------
declare @next_month int = month(getdate()) + 1;
set @next_month = case when @next_month > 12 then 1 else @next_month end;

select 
    STUDENT.IDSTUDENT as [ID],
    STUDENT.NAME as [ФИО],
    datediff(year, STUDENT.BDAY, getdate()) - 
    case 
        when dateadd(year, datediff(year, STUDENT.BDAY, getdate()), STUDENT.BDAY) > getdate() 
        then 1 
        else 0 
    end as [Возраст]
from STUDENT 
where month(STUDENT.BDAY) = @next_month;
-------------------------------

declare @group int = 5;

select 
    @group as [Группа],
    case
        when datepart(weekday, PDATE) = 1 then 'Воскресенье'
        when datepart(weekday, PDATE) = 2 then 'Понедельник'
        when datepart(weekday, PDATE) = 3 then 'Вторник'
        when datepart(weekday, PDATE) = 4 then 'Среда'
        when datepart(weekday, PDATE) = 5 then 'Четверг'
        when datepart(weekday, PDATE) = 6 then 'Пятница'
        when datepart(weekday, PDATE) = 7 then 'Суббота'
    end as [День недели],
    PDATE as [Дата экзамена]
from 
    PROGRESS 
    inner join STUDENT on PROGRESS.IDSTUDENT = STUDENT.IDSTUDENT
where 
    SUBJECT = 'СУБД'
    and STUDENT.IDGROUP = @group
order by PDATE;


--task 5
declare @student_count int = (select count(*) from STUDENT where STUDENT.NAME like '%Александр%');
if (@student_count > 0) 
    print 'Есть студенты с именем Александр в количестве ' + cast(@student_count as varchar(10))
else 
    print 'Студентов с именем Александр нет в БД';


--task 6
select *
from (
    select 
        case 
            when PROGRESS.NOTE between 4 and 5 then '4-5'
            when PROGRESS.NOTE between 6 and 7 then '6-7'
            when PROGRESS.NOTE between 8 and 9 then '8-9'
            else '10'
        end as [Оценка], 
        count(*) as [Количество]
    from PROGRESS
        inner join STUDENT on PROGRESS.IDSTUDENT = STUDENT.IDSTUDENT 
        inner join GROUPS on STUDENT.IDGROUP = GROUPS.IDGROUP
        inner join FACULTY on GROUPS.FACULTY = FACULTY.FACULTY
    where FACULTY.FACULTY = 'ХТиТ'
    group by case
        when PROGRESS.NOTE between 4 and 5 then '4-5'
        when PROGRESS.NOTE between 6 and 7 then '6-7'
        when PROGRESS.NOTE between 8 and 9 then '8-9'
        else '10'
        end
) as T
order by 
    case [Оценка]
        when '4-5' then 3
        when '6-7' then 2
        when '8-9' then 1
        else 0
    end;

--task 7
set nocount on;
create table #temp_table (id int, information varchar(100));

declare @i int = 1;
declare @max_iterations int = 100;

while @i <= @max_iterations
begin 
    insert into #temp_table(id, information)
    values (abs(checksum(newid())) % 3000, replicate('string ', 5)); 
    
    set @i = @i + 1;
end;

select * from #temp_table
order by id;

drop table #temp_table;

--task 8
declare @counter int = 0;
while @counter < 10
begin
	set @counter = @counter + 1;
	print @counter;
	if (@counter = 5) 
	begin 
		print 'Counter is stoped...';
		return;
	end;
end;

--task 9
begin try
    update dbo.PROGRESS 
    set NOTE = 'none'
    where SUBJECT = 'ОАиП';
end try
begin catch
    print 'error_number: ' + cast(error_number() as varchar(10));
    print 'error_message: ' + error_message();
    print 'error_line: ' + cast(error_line() as varchar(10));
    print 'error_procedure: ' + isnull(error_procedure(), 'N/A');
    print 'error_severity: ' + cast(error_severity() as varchar(10));
    print 'error_state: ' + cast(error_state() as varchar(10));
end catch;