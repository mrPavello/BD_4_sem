use UNIVER;

--task 1
select 
	FACULTY.FACULTY as [Факультет],
	PULPIT.PULPIT_NAME as [Кафедра], 
	PROFESSION.PROFESSION_NAME as [Специальность]
from 
	PULPIT, FACULTY, PROFESSION
where 
	PULPIT.FACULTY = FACULTY.FACULTY
	and
	PULPIT.FACULTY = PROFESSION.FACULTY
	and
	FACULTY.FACULTY in (
		select PROFESSION.FACULTY 			
		from PROFESSION
		where 
			(PROFESSION_NAME like '%технологии%') 
			or 
			(PROFESSION_NAME like '%технология%')
	)
	and (
		PROFESSION.PROFESSION_NAME like '%технологии%'
		or
		PROFESSION.PROFESSION_NAME like '%технология%'
	)

--task 2
select 
	FACULTY.FACULTY as [Факультет],
	PULPIT.PULPIT_NAME as [Кафедра], 
	PROFESSION.PROFESSION_NAME as [Специальность]
from 
	PULPIT
	inner join FACULTY
		on PULPIT.FACULTY = FACULTY.FACULTY
	inner join PROFESSION
		on PULPIT.FACULTY = PROFESSION.FACULTY
where 
	FACULTY.FACULTY in (
		select PROFESSION.FACULTY 			
		from PROFESSION
		where 
			(PROFESSION_NAME like '%технологии%') 
			or 
			(PROFESSION_NAME like '%технология%')
	)
	and (
		PROFESSION.PROFESSION_NAME like '%технологии%'
		or
		PROFESSION.PROFESSION_NAME like '%технология%'
	)

--task 3
select 
	FACULTY.FACULTY as [Факультет],
	PULPIT.PULPIT_NAME as [Кафедра], 
	PROFESSION.PROFESSION_NAME as [Специальность]
from 
	PULPIT
	inner join FACULTY
		on PULPIT.FACULTY = FACULTY.FACULTY
	inner join PROFESSION
		on PULPIT.FACULTY = PROFESSION.FACULTY
		where 
			(PROFESSION_NAME like '%технологии%') 
			or 
			(PROFESSION_NAME like '%технология%')
			
--task 4
select distinct
	AUDITORIUM_NAME,
	AUDITORIUM_TYPE,
	AUDITORIUM_CAPACITY
from AUDITORIUM audit1
where 
	audit1.AUDITORIUM_CAPACITY = (
		select top(1) audit2.AUDITORIUM_CAPACITY 
		from AUDITORIUM audit2
		where audit2.AUDITORIUM_TYPE = audit1.AUDITORIUM_TYPE
		order by audit2.AUDITORIUM_CAPACITY desc
	)
order by audit1.AUDITORIUM_CAPACITY desc

--task 5
select FACULTY.FACULTY_NAME
from FACULTY
where not exists (
	select * 
	from PULPIT
	where PULPIT.FACULTY = FACULTY.FACULTY
)

--task 6
select top(1) 
	(select avg(NOTE) 
		from PROGRESS
		where SUBJECT like 'ОАиП'
	) as [ОАиП],
	(select avg(NOTE) 
		from PROGRESS
		where SUBJECT like 'КГ'
	) as [КГ],
	(select avg(NOTE) 
		from PROGRESS
		where SUBJECT like 'СУБД'
	) as [СУБД]
from PROGRESS

--task 7
select 
	AUDITORIUM,
	AUDITORIUM_TYPE,
	AUDITORIUM_CAPACITY
from AUDITORIUM
where AUDITORIUM_CAPACITY <= all (
	select a.AUDITORIUM_CAPACITY
	from AUDITORIUM a
	where a.AUDITORIUM like '%-1'	
)

--task 8
select distinct
	STUDENT.NAME,
	STUDENT.IDSTUDENT,
	PROGRESS.SUBJECT,
	PROGRESS.NOTE
from 
	STUDENT
	join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	PROGRESS.SUBJECT = 'ОАиП'
	and
	PROGRESS.NOTE >= any (
	select avg(PROGRESS.NOTE)
	from PROGRESS
	where PROGRESS.SUBJECT like 'ОАиП'
)