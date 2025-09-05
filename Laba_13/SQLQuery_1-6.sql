use univer;
go

--task 1
create procedure PSUBJECT
as
begin 
	declare @c int = (select count(*) from SUBJECT);
	select SUBJECT.SUBJECT['Код'], SUBJECT.SUBJECT_NAME['Дисциплина'], SUBJECT.PULPIT['Кафедра'] from SUBJECT;
	return @c;
end;
go

declare @count int = 0;
exec @count = PSUBJECT;
print 'Количество дисциплин: ' + cast(@count as varchar);
drop procedure PSUBJECT;
go

--task 2

/****** Object:  StoredProcedure [dbo].[PSUBJECT]    Script Date: 31.05.2025 22:57:27 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

ALTER procedure [dbo].[PSUBJECT] @p varchar(20) = null, @c int output
as
begin 
	declare @k int = (select count(*) from SUBJECT);
	select 
		SUBJECT.SUBJECT['Код'], 
		SUBJECT.SUBJECT_NAME['Дисциплина'], 
		SUBJECT.PULPIT['Кафедра'] 
	from SUBJECT
	where SUBJECT.PULPIT like @p;
	
	set @c = @@rowcount;
	return @k;
end;
go

declare @count int = 0, @p nvarchar(20) = 'ИСиТ', @r int; 
exec @count = PSUBJECT @p = @p, @c = @r output;
print 'Количество дисциплин на кафедре ' + cast(@p as varchar(5)) + ': ' + isnull(cast(@r as varchar(4)), 'null');
print 'Количество дисциплин всего: ' + cast(@count as varchar);
GO


--task 3
ALTER procedure [dbo].[PSUBJECT] @p varchar(20) = null
as
begin 
	declare @k int = (select count(*) from SUBJECT);
	select 
		SUBJECT.SUBJECT['Код'], 
		SUBJECT.SUBJECT_NAME['Дисциплина'], 
		SUBJECT.PULPIT['Кафедра'] 
	from SUBJECT
	where SUBJECT.PULPIT like @p;

	return @k;
end;
go


create table #SUBJECT (
	Код char(5) primary key,
	Дисциплина nvarchar(100),
	Кафедра char(5)
);
go

insert #SUBJECT exec PSUBJECT @p = 'ИСиТ';
insert #SUBJECT exec PSUBJECT @p = 'ЛУ';
select * from #SUBJECT;
drop table #SUBJECT;
go

--task 4
create procedure PAUDITORIUM_INSERT @a char(20), @n varchar(50), @c int = 0, @t char(10)
as
begin
	begin try
		insert into AUDITORIUM (AUDITORIUM, AUDITORIUM_TYPE, AUDITORIUM_CAPACITY, AUDITORIUM_NAME) 
			values (@a, @t, @c, @n);
		return 1;
	end try
	begin catch
		print 'error number: ' +  cast(error_number() as varchar(6));
		print 'message: ' + error_message();
		print 'severity: ' + cast(error_severity() as varchar(6));
		print 'state: ' + cast(error_state() as varchar(8));
		print 'line: ' + cast(error_line() as varchar(8));
		if error_procedure() is not null
			print 'procedure name: ' + error_procedure();
		return -1;
	end catch
end;
go

declare @result int;
exec @result = PAUDITORIUM_INSERT @a = '100-3a', @t = 'ЛК', @c = 240, @n = '100-3a';
print 'result of procedure: ' + cast(@result as varchar(2));

exec @result = PAUDITORIUM_INSERT @a = '230-3', @t = 'ЛБ-К', @c = 30, @n = '230-3';
print 'result of procedure: ' + cast(@result as varchar(2));
go

--task 5
create procedure SUBJECT_REPORT @p char(10)
as declare @count int = 0;
begin try
	declare @report nvarchar(max) = '', @current_subject char(10) = '';
	declare subj_rep cursor for
		select SUBJECT.SUBJECT 
		from SUBJECT
		where SUBJECT.PULPIT = @p;

	if not exists (
		select SUBJECT.SUBJECT 
		from SUBJECT
		where SUBJECT.PULPIT = @p
	) raiserror('Pulpit has not been found or has no disciplines', 11, 1);
	else
		open subj_rep;
		fetch subj_rep into @current_subject;
		while @@fetch_status = 0
		begin
			set @report = rtrim(@current_subject) + ', ' + @report;
			set @count = @count + 1;
			fetch subj_rep into @current_subject;
		end;

		print 'Дисциплины на кафедре ' + rtrim(@p) + ':';
		print @report;

		close subj_rep;
		deallocate subj_rep;
		return @count;
end try
begin catch
	print 'Error in parameters'
	if error_procedure() is not null
		print 'procedure name: ' + error_procedure();
	
	deallocate subj_rep;
	return -1;
end catch;
go

declare @count_in_report int = 0, @name char(10) = 'ИСиТ'
exec @count_in_report = SUBJECT_REPORT @p = @name;
print 'Number of disciplines in the report: ' + cast(@count_in_report as varchar(2));

drop procedure SUBJECT_REPORT
go


--task 6
create procedure PAUDITORIUM_INSERTX @a char(20), @n varchar(50), @c int = 0, @t char(10), @tn varchar(50) 
as
begin try
	set transaction isolation level serializable;
	begin tran
		insert into AUDITORIUM_TYPE (AUDITORIUM_TYPE, AUDITORIUM_TYPENAME) 
			values (@t, @tn);

		declare @result int;
		exec @result = PAUDITORIUM_INSERT @a = @a, @t = @t, @c = @c, @n = @n;
		if (@result = -1) raiserror('error in PAUDITORIUM_INSERT', 11, 1);
	commit tran
	return 1;
end try
begin catch
	print 'error number: ' +  cast(error_number() as varchar(6));
	print 'message: ' + error_message();
	print 'severity: ' + cast(error_severity() as varchar(6));
	print 'state: ' + cast(error_state() as varchar(8));
	print 'line: ' + cast(error_line() as varchar(8));
	if error_procedure() is not null
		print 'procedure name: ' + error_procedure();

	if @@trancount > 0 rollback tran;
	return -1;
end catch;

declare @res int;
exec @res = PAUDITORIUM_INSERTX @a = '239-4', @t = 'КПЗ', @c = 240, @n = '239-4', @tn = 'Кабинет практических занятий';
print 'result of procedure: ' + cast(@res as varchar(2));

drop procedure PAUDITORIUM_INSERTX;