use UNIVER;

--task 1
go
create view [Преподаватель]
as select
	TEACHER.TEACHER[Код],
	TEACHER.TEACHER_NAME[Имя],
	TEACHER.GENDER[Пол],
	TEACHER.PULPIT[Кафедра]
from TEACHER

go
select * from Преподаватель

go
drop view [Преподаватель]

--task 2
go

create view [Количество кафедр]
as select 
	FACULTY.[FACULTY_NAME][Факультет],
	count(PULPIT)[Количество]
from 
	FACULTY inner join PULPIT 
	on FACULTY.FACULTY = PULPIT.FACULTY
group by FACULTY.FACULTY_NAME

--go
--select * from [Количество кафедр]

--go
--drop view [Количество кафедр]

--task 3
go
create view [Аудитории](Код, Наименование)
as select 
	AUDITORIUM.[AUDITORIUM_TYPE][Код],
	AUDITORIUM.AUDITORIUM_NAME[Наименование аудитории]
from AUDITORIUM
where AUDITORIUM_TYPE like 'ЛК%'

go
select * from [Аудитории]

--insert into Аудитории values('ЛК', '222-1')
update Аудитории set Код = 'ЛК' where Наименование = '313-1'
delete Аудитории where Наименование = '236-1'

go
drop view [Аудитории]

--task 4
go
create view [Лекционные аудитории]
as select 
	AUDITORIUM.[AUDITORIUM_TYPE][Код],
	AUDITORIUM.AUDITORIUM_NAME[Наименование аудитории]
from AUDITORIUM
where AUDITORIUM_TYPE like 'ЛК%' with check option

go
select * from [Лекционные аудитории]

go
drop view [Лекционные аудитории]

--task 5
go
create view [Дисциплины]
as select 
	top 100 
	SUBJECT[Код],
	SUBJECT_NAME[Наименование дисциплины], 
	PULPIT[Кафедра]
from 
	SUBJECT
order by SUBJECT.SUBJECT_NAME

go	
select * from [Дисциплины]

go
drop view [Дисциплины]

--task 6
go
alter view [Количество кафедр] with schemabinding
as select 
	f.[FACULTY_NAME][Факультет],
	count(p.PULPIT)[Количество]
from 
	dbo.FACULTY f inner join dbo.PULPIT p
	on f.FACULTY = p.FACULTY
group by 
	f.FACULTY_NAME

go
select * from [Количество кафедр]

go
drop view [Количество кафедр]
