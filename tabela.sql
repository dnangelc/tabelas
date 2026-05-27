--TABELA LOGIN

create table login(

id int IDENTITY(1,1) primary key,

name varchar(255) NOT NULL,

username varchar(255) NOT NULL,

pass varchar(255) NOT NULL,

email varchar(255) NOT NULL,

isAdmin bit default 0,

isActive bit default 1,
);

--Utilizadores

insert into login(name, username, pass, email)
values ('André', 'Cardoso', '123', 'andre.cardoso@students');

insert into login(name, username, pass, email)
values ('Zeca', 'ZC', '1223', 'zeca.afonso@students');

insert into login(name, username, pass, email)
values ('Xavier', 'XC', '1223', 'xavier.afonso@students');

select * from login;


--TABELA PREDICTS

create table Predicts(

id int IDENTITY(1,1) primary key,

title varchar (255) not null,
);


--TABELA PREDICTOPTIONS

create table PredictsOptions(

id int IDENTITY(1,1) primary key,

predictID int,

options varchar (255) not null,

foreign key (predictID) references Predicts(id)
);

--Previsoes

insert into Predicts
values ('Portugal vai ganhar o mundial?');

insert into Predicts
values ('Portugal vai chegar em que fase do mundial?');

select * from Predicts;

--Opçoes

insert into PredictsOptions
values (1, 'Sim');
insert into PredictsOptions
values (1, 'Não');
insert into PredictsOptions
values (2, 'Oitavos de final');
insert into PredictsOptions
values (2, 'Quartos de final');
insert into PredictsOptions
values (2, 'Meias finais');
insert into PredictsOptions
values (2, 'Final');

select * from PredictsOptions;


--TABELA APOSTA

create table aposta(

id int IDENTITY(1,1) primary key,

userID int not null,

foreign key (userID) references login(id),

predictID int not null,

foreign key (predictID) references Predicts(id),

optionID int not null,

foreign key (optionID) references PredictsOptions(id),
);

--Aposta

insert into aposta
values(1, 1, 1);
insert into aposta
values(2, 2, 4);
insert into aposta
values(3, 1, 2);


select * from aposta;

SELECT * from PredictsOptions
join Predicts on PredictsOptions.predictID = Predicts.id
where predictID = 2;


--respostacerta

create table Winner(

id int IDENTITY(1,1) primary key,

predictID int not null,

foreign key (predictID) references Predicts(id),

winnerOptionID int not null,

foreign key (winnerOptionID) references PredictsOptions(id),

isActive bit default 0,

);

select * from Winner;


insert into Winner(predictID, winnerOptionID)
values (2, 4);
insert into Winner(predictID, winnerOptionID)
values (1, 1);


select * from Winner
join Predicts on Winner.predictID = Predicts.id
join PredictsOptions on Winner.winnerOptionID = PredictsOptions.id
where Winner.predictID = 2;
