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

insert into login(name, username, pass, email)
values ('Zeca', 'ZC', '1223', 'zeca.afonso@students');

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


insert into Predicts
values ('Portugal vai ganhar o mundial?');

select * from Predicts;


insert into PredictsOptions
values (2, 'Não');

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

insert into aposta
values(1, 1, 2);

select * from aposta;

SELECT * from PredictsOptions
join Predicts on PredictsOptions.predictID = Predicts.id
where predictID = 1;
