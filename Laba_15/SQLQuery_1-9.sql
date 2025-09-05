use UNIVER;
go

--task 1
drop table tr_audit;
go

create table tr_audit (
    id int identity,
    stmt varchar(20) check (stmt in ('ins', 'del', 'upd')),
    trname varchar(50),
    cc varchar(300)
);
go

create trigger tr_teacher_ins on TEACHER after insert
as 
	declare @a1 char(10), @a2 nvarchar(100), @a3 char(1), @a4 char(20), @in varchar(300);
	print 'Inserting';
	set @a1 = (select TEACHER from inserted);
	set @a2 = (select TEACHER_NAME from inserted);
	set @a3 = (select GENDER from inserted);
	set @a4 = (select PULPIT from inserted);
	set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;
	insert into tr_audit(stmt, trname, cc) values ('ins','tr_teacher_ins', @in);
return;
go

insert into TEACHER values('test_1', 'testing_1', 'м', 'ТЛ');
select * from tr_audit;
go

drop trigger tr_teacher_ins;
go


--task 2
create trigger tr_teacher_del on TEACHER after delete
as 
	declare @a1 char(10), @a2 nvarchar(100), @a3 char(1), @a4 char(20), @in varchar(300);
	print 'Deleting';
	set @a1 = (select TEACHER from deleted);
	set @a2 = (select TEACHER_NAME from deleted);
	set @a3 = (select GENDER from deleted);
	set @a4 = (select PULPIT from deleted);
	set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;
	insert into tr_audit(stmt, trname, cc) values ('del','tr_teacher_del', @in);
return;
go

delete TEACHER where TEACHER_NAME like 'testing'
select * from tr_audit;
go

drop trigger tr_teacher_del;
go


--task 3
create trigger tr_teacher_upd on TEACHER after update
as 
	declare @a1 char(10), @a2 nvarchar(100), @a3 char(1), @a4 char(20), @in varchar(300);
	print 'Updating';
	set @a1 = (select TEACHER from inserted);
	set @a2 = (select TEACHER_NAME from inserted);
	set @a3 = (select GENDER from inserted);
	set @a4 = (select PULPIT from inserted);
	set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;

	set @a1 = (select TEACHER from deleted);
	set @a2 = (select TEACHER_NAME from deleted);
	set @a3 = (select GENDER from deleted);
	set @a4 = (select PULPIT from deleted);
	set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;

	insert into tr_audit(stmt, trname, cc) values ('upd','tr_teacher_upd', @in);
return;
go

update TEACHER set TEACHER.PULPIT = 'OX' where TEACHER.TEACHER like 'test';
select * from tr_audit;
go

drop trigger tr_teacher_upd;
go



--task 4
create trigger tr_teacher on TEACHER after insert, delete, update
as
	declare @a1 char(10), @a2 nvarchar(100), @a3 char(1), @a4 char(20), @in varchar(300);
	declare 
		@ins int = (select count(*) from inserted),
        @del int = (select count(*) from deleted);
	if @ins > 0 and @del = 0
	begin
		print 'Inserting';
		set @a1 = (select TEACHER from inserted);
		set @a2 = (select TEACHER_NAME from inserted);
		set @a3 = (select GENDER from inserted);
		set @a4 = (select PULPIT from inserted);
		set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;
		insert into tr_audit(stmt, trname, cc) values ('ins','tr_teacher', @in);
	end;
	else if @ins = 0 and @del > 0
	begin
		print 'Deleting';
		set @a1 = (select TEACHER from deleted);
		set @a2 = (select TEACHER_NAME from deleted);
		set @a3 = (select GENDER from deleted);
		set @a4 = (select PULPIT from deleted);
		set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;
		insert into tr_audit(stmt, trname, cc) values ('del','tr_teacher', @in);
	end;
	else if @ins > 0 and @del > 0
	begin
		print 'Updating';

		set @a1 = (select TEACHER from inserted);
		set @a2 = (select TEACHER_NAME from inserted);
		set @a3 = (select GENDER from inserted);
		set @a4 = (select PULPIT from inserted);
		set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;

		set @a1 = (select TEACHER from deleted);
		set @a2 = (select TEACHER_NAME from deleted);
		set @a3 = (select GENDER from deleted);
		set @a4 = (select PULPIT from deleted);
		set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;

		insert into tr_audit(stmt, trname, cc) values ('upd','tr_teacher', @in);
	end;
return;
go

insert into TEACHER values ('test_3', 'testing_3', 'м', 'ОХ');
select * from tr_audit;
delete TEACHER where TEACHER_NAME ='testing_3'
select * from tr_audit;
update TEACHER set TEACHER = 'test' where TEACHER ='test_4'
select * from tr_audit;
go


--task 5
begin try
	insert into TEACHER values ('test_5', 'testing_5', 4, 'ОХ');
end try
begin catch
	print 'Error: ' + error_message();
end catch;

select * from tr_audit;
go

drop trigger tr_teacher;
go


--task 6
create trigger tr_teacher_del1 on TEACHER after delete
as 
	declare @a1 char(10), @a2 nvarchar(100), @a3 char(1), @a4 char(20), @in varchar(300);
	print 'Deleting';
	set @a1 = (select TEACHER from deleted);
	set @a2 = (select TEACHER_NAME from deleted);
	set @a3 = (select GENDER from deleted);
	set @a4 = (select PULPIT from deleted);
	set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;
	insert into tr_audit(stmt, trname, cc) values ('del','tr_teacher_del1', @in);
return;
go

create trigger tr_teacher_del2 on TEACHER after delete
as 
	declare @a1 char(10), @a2 nvarchar(100), @a3 char(1), @a4 char(20), @in varchar(300);
	print 'Deleting';
	set @a1 = (select TEACHER from deleted);
	set @a2 = (select TEACHER_NAME from deleted);
	set @a3 = (select GENDER from deleted);
	set @a4 = (select PULPIT from deleted);
	set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;
	insert into tr_audit(stmt, trname, cc) values ('del','tr_teacher_del2', @in);
return;
go

create trigger tr_teacher_del3 on TEACHER after delete
as 
	declare @a1 char(10), @a2 nvarchar(100), @a3 char(1), @a4 char(20), @in varchar(300);
	print 'Deleting';
	set @a1 = (select TEACHER from deleted);
	set @a2 = (select TEACHER_NAME from deleted);
	set @a3 = (select GENDER from deleted);
	set @a4 = (select PULPIT from deleted);
	set @in = @a1 + ' ' + @a2 + ' ' + @a3 + ' ' + @a4;
	insert into tr_audit(stmt, trname, cc) values ('del','tr_teacher_del3', @in);
return;
go


select t.name, t.type_desc
from sys.triggers t 
	join sys.trigger_events e on t.object_id = e.object_id
where object_name(t.parent_id) = 'TEACHER' and e.type_desc = 'DELETE';

exec sp_settriggerorder
	@triggername = 'tr_teacher_del3', 
	@order = 'First', 
	@stmttype = 'DELETE';

exec sp_settriggerorder
	@triggername = 'tr_teacher_del2',
	@order = 'Last',
	@stmttype = 'DELETE';

insert into TEACHER values ('test_6', 'testing_6', 'м', 'ОХ');
delete TEACHER where TEACHER = 'test_6';
select * from tr_audit;
go

drop trigger tr_teacher_del1;
drop trigger tr_teacher_del2;
drop trigger tr_teacher_del3;
go


--task 7
create trigger tr_auditor on AUDITORIUM after insert, delete, update
as	
	declare @c int = (
		select sum(AUDITORIUM.AUDITORIUM_CAPACITY) 
		from AUDITORIUM
		where AUDITORIUM.AUDITORIUM_TYPE like 'ЛБ-К'
	);
	if(@c > 200)
	begin
		raiserror('Общая вместимость лабораторных кабинетов не может быть болше 200', 10, 1);
		rollback;
	end;
return;
go

update AUDITORIUM set AUDITORIUM_CAPACITY = 100 where AUDITORIUM_TYPE = 'ЛБ-К';
go

drop trigger tr_auditor;
go


--task 8
create trigger tr_fac on FACULTY instead of delete
as raiserror('Deleting is prohibited', 10, 1);
return;
go

delete FACULTY where FACULTY.FACULTY = 'ХТиТ';
go

drop trigger tr_fac;
go



--task 9
create trigger ddl_univer on database for ddl_database_level_events
as begin
	declare @t varchar(50) =  EVENTDATA().value('(/EVENT_INSTANCE/EventType)[1]', 'varchar(50)');
	declare @t1 varchar(50) = EVENTDATA().value('(/EVENT_INSTANCE/ObjectName)[1]', 'varchar(50)');
	declare @t2 varchar(50) = EVENTDATA().value('(/EVENT_INSTANCE/ObjectType)[1]', 'varchar(50)'); 

	print 'Тип события: ' + @t;
	print 'Имя объекта: ' + @t1;
	print 'Тип объеекта: ' + @t2;
	raiserror('Операции по изменению струтуры таблиц запрещены!', 16, 1);

	rollback;
end;
go

create table newTable(id int, field varchar(100));
go

drop trigger ddl_univer on database;
