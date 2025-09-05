use univer;

--task 1
set nocount on;

if exists(
	select * from sys.objects 
	where object_id = object_id(N'dbo.firstTable')
)
drop table firstTable;

declare @c int, @flag char = 'c';
set implicit_transactions on

create table firstTable (x int, field nvarchar(20));
insert firstTable values (1, 'gold'), (2, 'cilver'), (3, 'bronze');

set @c = (select count(*) from firstTable);
print 'count of row in firstTable: ' + cast(@c as varchar(2));

if @flag = 'c' commit;
else rollback;

set implicit_transactions off

if exists (
	select * from sys.objects
	where object_id = object_id(N'dbo.firstTable')
)
print 'the firstTable table exists';
else print 'the firstTable table does not exists';

--task 2
begin try
	begin tran
		insert into STUDENT (IDGROUP, NAME, BDAY) values ('10', 'Селюжицкий Егор Николаевич', '1994-12-03');
		insert into STUDENT (IDGROUP, NAME, BDAY) values (10, 'Мирчен Петр Александрович', '1994-10-06');
		delete STUDENT where IDSTUDENT = 1194;
	commit tran;
end try
begin catch
	print 'error: ' + cast(error_number() as varchar(5)) + ' ' + error_message();
	if @@trancount > 0 rollback tran;
end catch;

--task 3
declare @point varchar(32) = 'p0';
begin try 
	begin tran
		delete AUDITORIUM where AUDITORIUM like '201-3a';
		set @point = 'p1';
		save tran @point;

		insert AUDITORIUM values('200-3a', 'ЛК', 240, '200-3a');
		set @point = 'p2';
		save tran @point;

		insert AUDITORIUM values('308-1', 'ЛБ-К', 15, '3008-1');
	commit tran;
end try
begin catch
	print 'error: ' + cast(error_number() as varchar(5)) + ' ' + error_message();
	if @@trancount > 0 
	begin
		print 'control point: ' + @point;
		if @point = 'p2'
			rollback tran p2;
		if @point = 'p1'
			rollback tran p1;
		else rollback
	end
end catch

--task 4
--task 5
--task 6
--task 7


--task 8
begin tran 
	insert AUDITORIUM values ('112-1', 'ЛБ-К', 15, '112-1');
	begin tran
		update AUDITORIUM set AUDITORIUM_CAPACITY = 18 where AUDITORIUM = '112-1';
	commit;
commit;
select * from AUDITORIUM where AUDITORIUM = '112-1';

