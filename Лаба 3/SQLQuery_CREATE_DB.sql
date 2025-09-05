use master;
go

if DB_ID('R_MyBase') is not null
begin
	ALTER DATABASE R_MyBase SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE R_MyBase;
    PRINT 'Существующая БД R_MyBase удалена.';
end

CREATE database R_MyBase
on primary 
(	
	name = N'R_MyBase_mdf', 
	filename = N'E:\4 семестр\БД\Лаба 3\R_MyBase_mdf.mdf', 
	size = 10240Kb, 
	maxsize = UNLIMITED, 
	filegrowth = 1024Kb
),
(	
	name = N'R_MyBase_ndf', 
	filename = N'E:\4 семестр\БД\Лаба 3\R_MyBase_ndf.ndf', 
	size = 10240Kb, 
	maxsize = 1Gb, 
	filegrowth = 25%
),
filegroup FG1
(	
	name = N'R_MyBase_fg1_1', 
	filename = N'E:\4 семестр\БД\Лаба 3\R_MyBase_fg1_1.ndf', 
	size = 10240Kb, 
	maxsize = 1Gb, 
	filegrowth = 25%
),
(	
	name = N'R_MyBase_fg1_2', 
	filename = N'E:\4 семестр\БД\Лаба 3\R_MyBase_fg1_2.ndf', 
	size = 10240Kb, 
	maxsize = 1Gb, 
	filegrowth = 25%
)
log on 
(	
	name = N'R_MyBase_log', filename = N'E:\4 семестр\БД\Лаба 3\R_MyBase_log.ldf',
	size = 10240Kb, maxsize = 2048Gb, filegrowth = 10%
)
go
