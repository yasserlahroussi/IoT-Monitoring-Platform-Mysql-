#creation_de_database

create database if not exists livrable;

use livrable;

#creation_des_tableau

create table location(
id_location int not null auto_increment primary key,
nom varchar(20),
adresse varchar(50),
description varchar(200)
);

create table Devices (
    id_devise int not null auto_increment primary key,
    nom varchar(20),
    numero int unique,
    etat enum(
        'en ligne',
        'hors ligne',
        'en maintenance'
    ),
    id_location int,
    foreign key (id_location) REFERENCES location (id_location)
);

create table Sensors (
    id_sensors int not null auto_increment primary key,
    nom varchar(20),
    type enum(
        'Capteur de température',
        'Capteur de humidité',
        'Capteur de mouvement',
        'Capteur de pression',
        'Capteur de luminosité'
    ),
    unité varchar(20),
    id_devise int,
    foreign key (id_devise) REFERENCES Devices (id_devise)
);

create table Measurements (
    id_Measurements int not null auto_increment primary key,
    valeur int,
    date_heure DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_sensors int,
    foreign key (id_sensors) REFERENCES Sensors (id_sensors)
);

create table Groupes (
    id_groupe int not null auto_increment primary key,
    nom varchar(20),
    description varchar(200)
);

create table groupetodevice (
    id_devise int,
    id_groupe int,
    foreign key (id_devise) references Devices (id_devise),
    foreign key (id_groupe) references Groupes (id_groupe)
);

#insertion_des_donnes_dans_les_tableau

insert into location (nom, adresse, description) values
('Usine Casablanca', '12 Bd Zerktouni, Casablanca', 'Site de production principal'),
('Entrepôt Tanger', 'Zone Franche, Tanger', 'Stockage et logistique'),
('Bureau Rabat', '5 Av. Mohammed V, Rabat', 'Bureaux administratifs'),
('Serre Agadir', 'Route de Taroudant, Agadir', 'Serre agricole connectée');

insert into
    Devices (
        nom,
        numero,
        etat,
        id_location
    )
values (
        'ESP32-A1',
        1001,
        'en ligne',
        1
    ),
    (
        'ESP32-A2',
        1002,
        'en ligne',
        1
    ),
    (
        'RPi-B1',
        2001,
        'hors ligne',
        2
    ),
    (
        'RPi-B2',
        2002,
        'en maintenance',
        2
    ),
    (
        'Arduino-C1',
        3001,
        'en ligne',
        3
    ),
    (
        'ESP32-D1',
        4001,
        'en ligne',
        4
    );

insert into
    Sensors (nom, type, unité, id_devise)
values (
        'Temp-A1',
        'Capteur de température',
        '°C',
        1
    ),
    (
        'Hum-A1',
        'Capteur de humidité',
        '%',
        1
    ),
    (
        'Mouv-A2',
        'Capteur de mouvement',
        'bool',
        2
    ),
    (
        'Press-B1',
        'Capteur de pression',
        'hPa',
        3
    ),
    (
        'Lum-C1',
        'Capteur de luminosité',
        'lux',
        5
    ),
    (
        'Temp-D1',
        'Capteur de température',
        '°C',
        6
    ),
    (
        'Hum-D1',
        'Capteur de humidité',
        '%',
        6
    );

insert into
    Measurements (valeur, id_sensors)
values (24, 1),
    (26, 1),
    (55, 2),
    (60, 2),
    (1, 3),
    (1013, 4),
    (450, 5),
    (30, 6),
    (33, 6),
    (70, 7);

insert into
    Groupes (nom, description)
values (
        'Production',
        'Appareils de la zone de production'
    ),
    (
        'Logistique',
        'Appareils de stockage et transport'
    ),
    (
        'Agriculture',
        'Appareils de la serre'
    ),
    (
        'Administration',
        'Appareils des bureaux'
    );

insert into
    groupetodevice (id_devise, id_groupe)
values (1, 1),
    (2, 1),
    (3, 2),
    (4, 2),
    (5, 4),
    (6, 3),
    (1, 3);

