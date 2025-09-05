use UNIVER;

--task 1
select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ХТиТ'
group by rollup(GROUPS.PROFESSION, PROGRESS.SUBJECT)

--task 2
select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ХТиТ'
group by cube(GROUPS.PROFESSION, PROGRESS.SUBJECT)

--task 3
select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ТОВ'
group by GROUPS.PROFESSION, PROGRESS.SUBJECT

union

select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ХТиТ'
group by GROUPS.PROFESSION, PROGRESS.SUBJECT
----------------------------------------------
select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ТОВ'
group by GROUPS.PROFESSION, PROGRESS.SUBJECT

union all

select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ХТиТ'
group by GROUPS.PROFESSION, PROGRESS.SUBJECT


--task 4
select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ТОВ'
group by GROUPS.PROFESSION, PROGRESS.SUBJECT

intersect

select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ХТиТ'
group by GROUPS.PROFESSION, PROGRESS.SUBJECT

--task 5
select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ХТиТ'
group by GROUPS.PROFESSION, PROGRESS.SUBJECT

except

select 
	GROUPS.PROFESSION[Специальность],
	PROGRESS.SUBJECT[Диcциплина],
	round(avg(cast(PROGRESS.NOTE as float(1))), 2) as [Средняя оценка]
from 
	FACULTY 
	inner join GROUPS on FACULTY.FACULTY = GROUPS.FACULTY
	inner join STUDENT on GROUPS.IDGROUP = STUDENT.IDGROUP
	inner join PROGRESS on STUDENT.IDSTUDENT = PROGRESS.IDSTUDENT
where 
	FACULTY.FACULTY = 'ТОВ'
group by GROUPS.PROFESSION, PROGRESS.SUBJECT
