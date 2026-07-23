CREATE DATABASE ordinateur;

DROP TABLE IF EXISTS ordinateur_etat CASCADE;
DROP TABLE IF EXISTS ordinateur CASCADE;
DROP TABLE IF EXISTS modele CASCADE;
DROP TABLE IF EXISTS marque CASCADE;
DROP TABLE IF EXISTS etat CASCADE;
DROP TABLE IF EXISTS panne CASCADE;
DROP TABLE IF EXISTS utilisateur CASCADE;

CREATE TABLE marque (
    id_marque SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE modele (
    id_modele SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL,
    id_marque INT NOT NULL REFERENCES marque(id_marque)
);

CREATE TABLE ordinateur (
    id_ordinateur SERIAL PRIMARY KEY,
    id_modele INT NOT NULL REFERENCES modele(id_modele),
    ram INT NOT NULL,
    processeur VARCHAR(50),
    stockage INT NOT NULL
);

CREATE TABLE utilisateur (
    id_utilisateur SERIAL PRIMARY KEY,
    nom_utilisateur VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'user'
);

CREATE TABLE etat (
    id_etat SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE panne (
    id_panne SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE ordinateur_etat (
    id SERIAL PRIMARY KEY,
    id_ordinateur INT NOT NULL REFERENCES ordinateur(id_ordinateur),
    id_etat INT NOT NULL REFERENCES etat(id_etat),
    id_panne INT REFERENCES panne(id_panne),
    date_changement TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    observations VARCHAR(255)
);

