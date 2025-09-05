use UNIVER;
go

--task 1
create function count_students(@faculty varchar(20)) 
returns int
as begin 
	declare @st_count int = 0;
	set @st_count = (
		select count(*) 
		from STUDENT
			inner join GROUPS on STUDENT.IDGROUP = GROUPS.IDGROUP
			where GROUPS.FACULTY = @faculty
	);
	return @st_count;
end;
go

declare @count_stud int = dbo.count_students('ХТиТ');
print 'Количество студентов на факульете ХТиТ: ' + cast(@count_stud as varchar(4));
go
-----------
alter function count_students(@faculty varchar(20), @prof varchar(20) = null)
returns int
as begin 
	declare @st_count int = 0;
	set @st_count = (
		select count(*) 
		from STUDENT
			inner join GROUPS on STUDENT.IDGROUP = GROUPS.IDGROUP
			where GROUPS.FACULTY = @faculty 
				and (@prof is null or GROUPS.PROFESSION = @prof)
	);
	return @st_count;
end;
go

select dbo.count_students('ИЭФ', 'Экономика и управление на предприятии') as StudentsCount;
drop function dbo.count_students;
go

--task 2
create function fsunjects(@p varchar(20))
returns varchar(300)
as begin
	declare @disciplines varchar(300) = 'Дисциплины: ';
	declare @discipline varchar(10);

	declare DiscCursor cursor local static
		for select SUBJECT.SUBJECT 
			from SUBJECT
			where SUBJECT.PULPIT = @p;

	open DiscCursor;
	fetch DiscCursor into @discipline;
	while @@fetch_status = 0
	begin
		set @disciplines = @disciplines + ', ' + rtrim(@discipline);
		fetch DiscCursor into @discipline;
	end;
	
	close DiscCursor;
	deallocate DiscCursor;
	
	set @disciplines = @disciplines + '.';

	return @disciplines;
end;
go

select PULPIT, dbo.fsunjects(PULPIT) as Discilpines from PULPIT;
drop function dbo.fsunjects;
go


--task 3
create function ffacpul(@f varchar(20), @p varchar(20))
returns table
as return 
	select 
		FACULTY.FACULTY as FacultyCode, 
		PULPIT.PULPIT as PulpitCode
	from 
		FACULTY 
		left outer join PULPIT on FACULTY.FACULTY = PULPIT.FACULTY
	where 
		FACULTY.FACULTY = isnull(@f, FACULTY.FACULTY)
		and PULPIT.PULPIT = isnull(@p, PULPIT.PULPIT);
go

select * from dbo.ffacpul(null, null);
select * from dbo.ffacpul('ХТиТ', null);
select * from dbo.ffacpul(null, 'ИСиТ');
select * from dbo.ffacpul('ЛХФ', 'ЛУ');
drop function dbo.ffacpul;
go

--task 4
create function fcteacher(@p varchar(20))
returns int
as begin
	declare @count_teacher int = 0;
	set @count_teacher = (
		select count(*)
		from TEACHER
		where TEACHER.PULPIT = isnull(@p, TEACHER.PULPIT)
	);

	return @count_teacher;
end;
go

select PULPIT, dbo.fcteacher(PULPIT) [Количество преподавателей] from PULPIT;
select dbo.fcteacher(null) [Всего преподавателей];

drop function dbo.fcteacher;
go

--task 6
create function count_pulpit(@f varchar(20))
returns int
as begin
	declare @c int = 0;
	set @c = (
		select count(*) 
		from PULPIT
		where PULPIT.FACULTY = @f
	);

	return @c;
end;
go

create function count_groups(@f varchar(20))
returns int
as begin
    declare @c int = 0;
    set @c = (
        select count(*) 
        from GROUPS
        where GROUPS.FACULTY = @f
    );
    return @c;
end;
go

create function count_students(@f varchar(20))
returns int
as begin
    declare @c int = 0;
    set @c = (
        select count(*) 
        from STUDENT
        where STUDENT.IDGROUP in (
            select IDGROUP 
            from GROUPS 
            where GROUPS.FACULTY = @f
        )
    );
    return @c;
end;
go

create function count_specialties(@f varchar(20))
returns int
as begin
    declare @c int = 0;
    set @c = (
        select count(distinct PROFESSION)
        from GROUPS
        where GROUPS.FACULTY = @f
    );
    return @c;
end;
go


create function faculty_report(@c int)
returns @fr table(
	[Факультет] varchar(50), [Количество кафедр] int, [Количество групп] int, 
	[Количество студентов] int, [Количество специальностей] int
) 
as begin
	declare cc Cursor static for
		select FACULTY 
		from FACULTY
		where dbo.count_students(FACULTY) > @c;
	declare @f varchar(30);

	open cc;
	fetch cc into @f;
	while @@fetch_status = 0
	begin
		insert @fr values (
			@f,
			dbo.count_pulpit(@f),
			dbo.count_groups(@f),
			dbo.count_students(@f),
			dbo.count_specialties(@f)
		);
		fetch cc into @f;
	end;
	close cc;
	deallocate cc;
	return;
end;
go

select * from dbo.faculty_report(0);

drop function dbo.count_groups;
drop function dbo.count_specialties;
drop function dbo.count_pulpit;
drop function dbo.count_students;
drop function dbo.faculty_report;