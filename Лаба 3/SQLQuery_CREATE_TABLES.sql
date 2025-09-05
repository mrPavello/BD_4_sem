use R_MyBase

--Task 2
CREATE TABLE Предприятия
(
	ID_предприятия int primary key,
	Наименование_предприятия nvarchar(40) not null,
	Телефон nvarchar(20) not null,
	Контактное_лицо nvarchar(50) not null,
	Банковские_реквизиты nvarchar(33)
) on [primary];

CREATE TABLE Показатели
(
	ID_показателя int primary key,
	Название_показателя nvarchar(30) not null,
	Важность_показателя nvarchar(20) not null
) on [primary];

CREATE TABLE Результаты
(
	ID_результата int primary key,
	ID_предприятия int foreign key references Предприятия(ID_предприятия),
	ID_показателя int foreign key references Показатели(ID_показателя),
	Дата_измерения date,
	Значение_показателя decimal(18,2)
) on FG1;