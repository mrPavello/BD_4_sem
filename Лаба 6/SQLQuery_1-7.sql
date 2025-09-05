use UNIVER;


--task 1-2
select 
	AUDITORIUM.AUDITORIUM_TYPE[Тип аудитории],
	max(AUDITORIUM_CAPACITY)[Максимальная вместимость],
	avg(AUDITORIUM_CAPACITY)[Средняя вместимость],
	min(AUDITORIUM_CAPACITY)[Минимальная вместимотсь],
	sum(AUDITORIUM_CAPACITY)[Сумарная вместимость],
	count(AUDITORIUM_CAPACITY)[Количество аудиторий]
from
	AUDITORIUM 
	inner join 
	AUDITORIUM_TYPE
	on AUDITORIUM.AUDITORIUM_TYPE = AUDITORIUM_TYPE.AUDITORIUM_TYPE
group by AUDITORIUM.AUDITORIUM_TYPE

--task 3
select *
from (
	select case 
		when PROGRESS.NOTE between 4 and 5 then '4-5'
		when PROGRESS.NOTE between 6 and 7 then '6-7'
		when PROGRESS.NOTE between 8 and 9 then '8-9'
		else '10'
		end[Оценка], count(*)[Количество]
	from PROGRESS 
	group by case
		when PROGRESS.NOTE between 4 and 5 then '4-5'
		when PROGRESS.NOTE between 6 and 7 then '6-7'
		when PROGRESS.NOTE between 8 and 9 then '8-9'
		else '10'
		end
) as T
order by case[Оценка]
	when '4-5' then 3
	when '6-7' then 2
	when '8-9' then 1
	else 0
	end


--task 4
select 
	FACULTY.FACULTY[Факультет],
	GROUPS.PROFESSION[Специальность],
	GROUPS.IDGROUP[Группа],
	(year(getdate()) - GROUPS.YEAR_FIRST)[Курс],
	round(avg(cast(NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
group by FACULTY.FACULTY, GROUPS.PROFESSION, GROUPS.YEAR_FIRST, GROUPS.IDGROUP
order by [Средняя оценка] desc


--task 5
select 
	FACULTY.FACULTY[Факультет],
	GROUPS.PROFESSION[Специальность],
	GROUPS.IDGROUP[Группа],
	round(avg(cast(NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	PROGRESS.SUBJECT = 'БД'
	or
	PROGRESS.SUBJECT = 'ОАиП'
group by 
	FACULTY.FACULTY, 
	GROUPS.PROFESSION, 
	GROUPS.YEAR_FIRST, 
	GROUPS.IDGROUP
order by [Средняя оценка] desc


--task 6
select
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Дисциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from FACULTY
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where FACULTY.FACULTY = 'ТОВ'
group by 
	GROUPS.PROFESSION, 
	PROGRESS.SUBJECT
order by 
	GROUPS.PROFESSION, 
	[Средняя оценка] 
	desc

--task 7
select 
	PROGRESS.SUBJECT[Дисциплина],
	count(PROGRESS.NOTE) [Количество студентов с 8 или 9]
from 
	PROGRESS
where
	PROGRESS.NOTE in (8, 9)
group by 
	PROGRESS.SUBJECT
having 
	count(*) > 0
order by
	[Количество студентов с 8 или 9] desc, 
    [Дисциплина] asc