use univer

--task 4
--A--2nd
set transaction isolation level read uncommitted
begin transaction
	--грязное чтение
	select * from AUDITORIUM
	where AUDITORIUM like '408-2';	

	waitfor delay '00:00:06';

	select * from AUDITORIUM
	where AUDITORIUM like '408-2';	
commit transaction;

--A--1st
set transaction isolation level read uncommitted
begin transaction
	--неповторяющееся чтение
	select * from AUDITORIUM
	where AUDITORIUM_TYPE = 'ЛК'

	waitfor delay '00:00:07';

	select * from AUDITORIUM
	where AUDITORIUM_TYPE = 'ЛК'
	
commit transaction;




--A--1st
set transaction isolation level read uncommitted
begin transaction
	--фантомное чтение
	select * from AUDITORIUM
	where AUDITORIUM = '110-1';

	waitfor delay '00:00:05';

	select * from AUDITORIUM
	where AUDITORIUM = '110-1';
	
commit transaction;


--task 5
--A--2nd
set transaction isolation level read committed
begin transaction
	--грязное чтение
	select * from AUDITORIUM
	where AUDITORIUM like '408-2';	

	waitfor delay '00:00:06';

	select * from AUDITORIUM
	where AUDITORIUM like '408-2';	
commit transaction;

--A--1st
set transaction isolation level read committed
begin transaction
	--неповторяющееся чтение
	select * from AUDITORIUM
	where AUDITORIUM_TYPE = 'ЛК'

	waitfor delay '00:00:07';

	select * from AUDITORIUM
	where AUDITORIUM_TYPE = 'ЛК'
	
commit transaction;

--A--1st
set transaction isolation level read committed
begin transaction
	--фантомное чтение
	select * from AUDITORIUM
	where AUDITORIUM = '110-1';

	waitfor delay '00:00:05';

	select * from AUDITORIUM
	where AUDITORIUM = '110-1';
	
commit transaction;


--task 6
--A--2nd
set transaction isolation level repeatable read
begin transaction
	--грязное чтение
	select * from AUDITORIUM
	where AUDITORIUM like '408-2';	

	waitfor delay '00:00:06';

	select * from AUDITORIUM
	where AUDITORIUM like '408-2';	
commit transaction;

--A--1st
set transaction isolation level repeatable read
begin transaction
	--неповторяющееся чтение
	select * from AUDITORIUM
	where AUDITORIUM_TYPE = 'ЛК'

	waitfor delay '00:00:07';

	select * from AUDITORIUM
	where AUDITORIUM_TYPE = 'ЛК'
	
commit transaction;


--A--1st
set transaction isolation level repeatable read
begin transaction
	--фантомное чтение
	select * from AUDITORIUM
	where AUDITORIUM = '110-1';

	waitfor delay '00:00:05';

	select * from AUDITORIUM
	where AUDITORIUM = '110-1';
	
commit transaction;



--task 7
--A--2nd
set transaction isolation level serializable
begin transaction
	--грязное чтение
	select * from AUDITORIUM
	where AUDITORIUM like '408-2';	

	waitfor delay '00:00:06';

	select * from AUDITORIUM
	where AUDITORIUM like '408-2';	
commit transaction;

--A--1st
set transaction isolation level serializable
begin transaction
	--неповторяющееся чтение
	select * from AUDITORIUM
	where AUDITORIUM_TYPE = 'ЛК'

	waitfor delay '00:00:07';

	select * from AUDITORIUM
	where AUDITORIUM_TYPE = 'ЛК'
	
commit transaction;


--A--1st
set transaction isolation level serializable
begin transaction
	--фантомное чтение
	select * from AUDITORIUM
	where AUDITORIUM = '110-1';

	waitfor delay '00:00:05';

	select * from AUDITORIUM
	where AUDITORIUM = '110-1';
	
commit transaction;