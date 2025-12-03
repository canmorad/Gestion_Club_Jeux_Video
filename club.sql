use club;

create table membres (
    id int primary key auto_increment,
    nom varchar(100) not null,
    prenom varchar(100) not null,
    email varchar(100) unique,
    date_inscription date default(curdate())
);

create table jeux (
    id int primary key auto_increment,
    titre varchar(100) not null,
    studio varchar(100) not null,
    categrie varchar(100) not null,
    date_sortie date not null,
    nombre_exemplaire int not null
);

create table emprunts (
    id int primary key auto_increment,
    id_membre int,
    id_jeux int,
    date_emprunt date not null,
    date_retour date not null,
    constraint Fk_membre foreign key (id_membre) references membres (id),
    constraint Fk_jeux foreign key (id_jeux) references jeux (id)
);

create table tournois(
    id int primary key auto_increment,
    id_jeux int ,
    nom varchar(100) not null,
    date_tournoi date not null,
    recompense varchar(100) not null,
    constraint Fk_Jeux foreign key (id_jeux) references jeux (id)
);

create table resultats(
    id int primary key auto_increment,
    id_membre int ,
    id_tournoi int ,
    score int not null,
    classement int not null,
    constraint Fk_membre foreign key (id_membre) references membres (id) ,
    constraint Fk_tournois foreign key (id_tournoi) references tournois (id) 
);

create table abonnements(
    id int primary key auto_increment,
    id_membre int,
    id_type_abonnement int ,
    date_debut date not null,
    date_fin date not null,
    constraint Fk_membre foreign key (id_membre) references membres (id),
    constraint Fk_type_abonnement foreign key (id_type_abonnement) references typesAbonnements (id)
);

create table typesAbonnements(
    id int primary key auto_increment,
    nom_type varchar(50) not null,
    duree_mois int not null,
    prix decimal(10.2) not null,
    constraint CK_nom_type check (nom_type in ('Mensuel', 'Trimestriel' , 'Semestreil' , 'Annuel')),
    constraint CK_duree_mois check (duree_mois in (1,3,6,12))
);

insert into typesAbonnements (nom_type, duree_mois, prix)
values  ('Mensuel', 1, 50), 
        ('Trimestriel', 3, 120), 
        ('Semestreil', 6, 200), 
        ('Annuel', 12, 300);

insert into membres (nom, prenom, email , date_inscription)
values  ('Benaissa', 'Morad', 'morad.benaissa@gmail.com', '2023-01-28'),
        ('Benali', 'Karim', 'karimbenali@gmail.com', '2022-08-08'),
        ('Zahraoui', 'Salma', 'salma.zahraoui@gmail.com', '2023-01-28'),
        ('Idrissi', 'Youssef ', 'youssef.idrissi@gmail.com', '2020-08-08'),
        ('Marjane', 'Sara ', 'saramarjane@gmail.com', '2019-12-08'),
        ('Ouazzani', 'Aya', 'aya.ouazzani@gmail.com', '2022-01-28');

insert into jeux (titre, studio, categrie, date_sortie, nombre_exemplaire)
values ('FIFA 24', 'EA Sports' , 'Sport', '2023-09-29', 5),
       ('GTA V', 'Rockstar Games' , 'Action ', '2013-09-17', 3),
       ('Minecraft', 'Mojang' , 'Aventure', '2011-11-18', 8),
       ('Call of Duty MW3', 'Activision' , 'FPS', '2023-11-10', 4),
       ('Tekken 8 ', 'Bandai Namco' , 'Combat', '2024-01-26', 6);



insert into tournois (id_jeux, nom, date_tournoi, recompense)
values (5, 'Tekken Championship', '2025-06-01', '2000 MAD'),
       (1, 'FIFA Cup', '2025-06-10 ', '1500 MAD'),
       (3, 'Minecraft Build Battle', '2025-06-20 ', '1000 MAD'),
       (4, 'COD MW3 League', '2025-07-01', '2500 MAD');

delete from tournois;
insert into emprunts(id_membre, id_jeux, date_emprunt, date_retour)
values (1, 1 , '2025-05-01', '2025-05-10'),
       (2, 3 , '2025-05-05', '2025-05-12'),
       (3, 2 , '2025-05-07', '2025-05-14'),
       (4, 5 , '2025-05-08', ' 2025-05-15');
 

insert into resultats (id_membre, id_tournoi, score, classement)
values (4, 5, 980, 1),
       (2, 6, 750, 3),
       (1, 7, 820, 2),
       (3, 8, 600, 4),
       (5, 6, 900, 1);
delete from  resultats;      

insert into abonnements (id_membre, id_type_abonnement, date_debut, date_fin)
values (1, 2, '2025-01-10', '2025-04-10'),
       (2, 1, '2025-03-01', '2025-04-01'),
       (3, 4, '2025-02-15', '2026-02-15'),
       (4, 1, '2025-05-01', '2025-06-01'),
       (5, 3, '2025-04-20', '2025-10-20');

-- Lister les informations de tous les membres (pseudo, e-mail, date d'inscription).
select * from membres;

--Afficher la liste des jeux disponibles, avec leur titre, genre, et studio de développement.

select titre, studio,categrie from jeux;

--Afficher les détails d'un tournoi spécifique à partir de son nom.

select * from tournois where nom = 'fifa cup';

--Lister les emprunts en cours, incluant le pseudo du membre et le titre du jeu.

select m.nom, j.titre
from emprunts e 
join membres m on e.id_membre = m.id
join jeux j on e.id_jeux = j.id;

--Lister les membres ayant participé à un tournoi, avec leur pseudo, le nom du tournoi, et leur rang final.

select m.nom,t.nom, r.score
from resultats r 
join membres m on r.id_membre =  m.id 
join tournois t on  r.id_tournoi = t.id;

--Trouver les membres qui ont souscrit à un abonnement annuel.
select m.nom,m.prenom
from abonnements a
join membres m on a.id_membre = m.id
join typesabonnements t on a.id_type_abonnement = t.id
where t.duree_mois = 12;

--Trouver les jeux empruntés par un membre spécifique (via son pseudo).
select m.nom, m.prenom, j.titre
from emprunts e
join  membres m on e.id_membre = m.id
join  jeux j on e.id_jeux = j.id
where m.nom ='Benaissa';

--Lister tous les emprunts, en incluant le pseudo du membre et les informations sur le jeu (titre et studio de développement).
select m.nom, m.prenom, j.titre, j.studio, j.categrie
from emprunts e
join  membres m on e.id_membre = m.id
join  jeux j on e.id_jeux = j.id;

--Afficher la liste des membres et le type d'abonnement auquel ils sont associés.

select m.nom, m.prenom, t.nom_type
from abonnements a
join membres m on a.id_membre = m.id
join typesabonnements t on a.id_type_abonnement = t.id;

--Calculer le nombre total de jeux disponibles par genre.

select categrie,count(*) as 'nombre de jeux'
from jeux
group by categrie; 

--Trouver le tournoi avec le plus grand nombre de participants.
select id_tournoi, count(*) as nombre_participants
from resultats
group by id_tournoi
order by nombre_participants desc
limit 1;

--Afficher le nombre d'emprunts réalisés par chaque membre.
select m.id,m.nom, count(*)
from emprunts e
join membres m on e.id_membre = m.id
group by m.id;
