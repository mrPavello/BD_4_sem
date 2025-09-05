use UNIVER;
go

create procedure add_student @group int, @name varchar(50), @bday date
as 
begin
	
	insert STUDENT(IDGROUP, NAME, BDAY) values (@group, @name, @bday);
end;
go

exec add_student @group = 12, @name = 'Кудряев Алексей Витальевич', @bday = '1994-12-04';
select STUDENT.NAME from STUDENT where STUDENT.IDGROUP = 12;
drop procedure add_student;
go

delete STUDENT where STUDENT.NAME like 'Кудряев Алексей Витальевич';
go
