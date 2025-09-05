use univer;

--task 4-7
--B--1st
begin transaction
	--для грязного чтения
	update AUDITORIUM set AUDITORIUM_CAPACITY = 120 where AUDITORIUM like '408-2';

	waitfor delay '00:00:05';
rollback transaction;


--B--2nd	
begin transaction
	--для неповторяющегося чтения
	update AUDITORIUM set AUDITORIUM_NAME = '' where AUDITORIUM_TYPE like 'ЛК';
commit transaction;
select * from AUDITORIUM
where AUDITORIUM_TYPE = 'ЛК'	


--B--2nd
begin transaction
	--для фантомного чтения
	insert into AUDITORIUM values('110-1', 'ЛБ-К', 15, '110-1'); 
commit transaction;
select * from AUDITORIUM
where AUDITORIUM = '110-1';
