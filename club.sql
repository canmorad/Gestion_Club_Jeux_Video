use club;

create table membre(
    idMembre int primary key auto_increment,
    nom varchar(100) not null,
    prenom varchar(100) not null,
    email varchar(100) not null,
    dateInscription date default (curdate())
);

select * from membres where nom like '%n%';