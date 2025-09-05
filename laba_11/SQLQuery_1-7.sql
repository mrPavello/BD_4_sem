use univer;

--task 1
declare @subject nvarchar(50), @subjects nvarchar(max) = '';
declare @delimiter nvarchar(10) = ', ';

declare isit_cursor cursor for 
	select rtrim(SUBJECT_NAME) 
	from SUBJECT 
	where SUBJECT.PULPIT like 'ИСиТ';

open isit_cursor;

fetch next from isit_cursor into @subject;

while @@FETCH_STATUS = 0
begin
	if (@subjects = '')
		set @subjects = @subject;
	else
		set @subjects = @subject + @delimiter + @subjects;
	fetch next from isit_cursor into @subject;
end;

print 'Дисциплины кафедры ИСиТ:';
print @subjects;
close isit_cursor;
deallocate isit_cursor;


--task 2
declare students_cursor cursor local for
	select STUDENT.IDSTUDENT, STUDENT.NAME 
	from STUDENT
	where STUDENT.IDGROUP like 10;

declare @student_name nvarchar(30), @student_id int;
open students_cursor;

fetch students_cursor into @student_id, @student_name;
print '1. ' + cast(@student_id as varchar(10)) + ' ' + @student_name;
go

declare @student_name nvarchar(30), @student_id int;
fetch students_cursor into @student_id, @student_name;
print '2. ' + cast(@student_id as varchar(10)) + ' ' + @student_name;
go

---------------------------------
declare students_cursor cursor global for
	select STUDENT.IDSTUDENT, STUDENT.NAME 
	from STUDENT
	where STUDENT.IDGROUP like 10;

declare @student_name nvarchar(30), @student_id int;
open students_cursor;

fetch students_cursor into @student_id, @student_name;
print '1. ' + cast(@student_id as varchar(10)) + ' ' + @student_name;
go

declare @student_name nvarchar(30), @student_id int;
fetch students_cursor into @student_id, @student_name;
print '2. ' + cast(@student_id as varchar(10)) + ' ' + @student_name;

close students_cursor;
deallocate students_cursor;
go


--task 3
declare auditorium_cursor cursor local static for
	select AUDITORIUM.AUDITORIUM 
	from dbo.AUDITORIUM
	where AUDITORIUM_CAPACITY > 60;

open auditorium_cursor;
declare @auditorium nvarchar(10);
declare @auditoriums nvarchar(max) = '';
print 'Количество строк: '+cast(@@CURSOR_ROWS as varchar(5)); 
insert AUDITORIUM(AUDITORIUM, AUDITORIUM_CAPACITY, AUDITORIUM_NAME, AUDITORIUM_TYPE)
	values('201-3a', 240, '201-3a', 'ЛК');

fetch auditorium_cursor into @auditorium;

while @@FETCH_STATUS = 0
begin 
	set @auditoriums = @auditorium + ' ' + @auditoriums;
	fetch auditorium_cursor into @auditorium;
end;
print 'Аудитории вместимостью больше 60: '+ @auditoriums;
close auditorium_cursor;

delete AUDITORIUM where AUDITORIUM.AUDITORIUM_NAME like '200-3a';
go

declare auditorium_cursor cursor local dynamic for
	select AUDITORIUM.AUDITORIUM 
	from dbo.AUDITORIUM
	where AUDITORIUM_CAPACITY > 60;

open auditorium_cursor;
declare @auditorium nvarchar(10);
declare @auditoriums nvarchar(max) = '';
print 'Количество строк: '+cast(@@CURSOR_ROWS as varchar(5)); 
insert AUDITORIUM(AUDITORIUM, AUDITORIUM_CAPACITY, AUDITORIUM_NAME, AUDITORIUM_TYPE)
	values('202-3a', 240, '202-3a', 'ЛК');

fetch auditorium_cursor into @auditorium;

while @@FETCH_STATUS = 0
begin 
	set @auditoriums = @auditorium + ' ' + @auditoriums;
	fetch auditorium_cursor into @auditorium;
end;
print 'Аудитории вместимостью больше 60: '+ @auditoriums;
close auditorium_cursor;

go

--task_4
declare @auditorium nvarchar(10), @num int;
declare auditorium_cursor cursor local dynamic scroll for
	select 
		row_number() over (order by AUDITORIUM) N, 
		rtrim(AUDITORIUM)
	from dbo.AUDITORIUM
	where AUDITORIUM_CAPACITY < 60;

open auditorium_cursor;
fetch next from auditorium_cursor into @num, @auditorium;
print 'next row: ' + cast(@num as nvarchar(3)) + '. ' + rtrim(@auditorium);

fetch last from auditorium_cursor into @num, @auditorium;
print 'last row: ' + cast(@num as nvarchar(3)) + '. ' + rtrim(@auditorium);

fetch first from auditorium_cursor into @num, @auditorium;
print 'first row: ' + cast(@num as nvarchar(3)) + '. ' + rtrim(@auditorium);

fetch prior from auditorium_cursor into @num, @auditorium;
print 'prior row: ' + cast(@num as nvarchar(3)) + '. ' + rtrim(@auditorium);

fetch absolute 3 from auditorium_cursor into @num, @auditorium;
print 'absolute 3 row: ' + cast(@num as nvarchar(3)) + '. ' + rtrim(@auditorium);

fetch relative 2 from auditorium_cursor into @num, @auditorium;
print 'relative 2 row: ' + cast(@num as nvarchar(3)) + '. ' + rtrim(@auditorium);

close auditorium_cursor;

go

--task 5
declare @auditorium nvarchar(10), @type nvarchar(5);

select * from AUDITORIUM
declare auditorium_cursor cursor local dynamic for
	select  
		rtrim(AUDITORIUM),
		AUDITORIUM_TYPE
	from dbo.AUDITORIUM 
	for update;

open auditorium_cursor;
fetch auditorium_cursor into @auditorium, @type;
delete AUDITORIUM where current of auditorium_cursor;
fetch auditorium_cursor into @auditorium, @type;

update AUDITORIUM set AUDITORIUM.AUDITORIUM_CAPACITY = AUDITORIUM_CAPACITY + 10
	where current of auditorium_cursor;

close auditorium_cursor;
select * from AUDITORIUM

go
--task 6

declare prog_stud cursor local dynamic for
	select PROGRESS.IDSTUDENT, STUDENT.NAME, PROGRESS.NOTE
	from PROGRESS join STUDENT on PROGRESS.IDSTUDENT = STUDENT.IDSTUDENT
	where PROGRESS.NOTE < 4 
	for update

declare @id varchar(5), @nm varchar(50), @nt int;

open prog_stud;

fetch prog_stud into @id, @nm, @nt;
while @@fetch_status = 0
begin
	print @id + ': ' + @nm + ' (оценка ' + cast(@nt as varchar) + ')'
	delete from PROGRESS where current of prog_stud;

	fetch prog_stud into @id, @nm, @nt;
end

close prog_stud;
deallocate prog_stud;
go

-------------------------------
select * from PROGRESS
declare @id_stud varchar(5) = 1036;

declare prog cursor local dynamic for
	select PROGRESS.IDSTUDENT, STUDENT.NAME, PROGRESS.NOTE
	from PROGRESS join STUDENT on PROGRESS.IDSTUDENT = STUDENT.IDSTUDENT
	where PROGRESS.IDSTUDENT = @id_stud
	for update


declare @id varchar(5), @nm varchar(50), @nt int

open prog;
fetch prog into @id, @nm, @nt;

update PROGRESS set NOTE = NOTE + 1 where current of prog;
print @id + ': ' + @nm + ' (была оценка ' + cast(@nt as varchar) + ')'

close prog;
deallocate prog;
select * from PROGRESS