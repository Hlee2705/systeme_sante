-- =========================================
-- CREATION DE LA BASE DE DONNEES
-- =========================================

CREATE DATABASE sys_sante;

\c sys_sante;


-- =========================================
-- TABLE ROLE
-- =========================================

CREATE TABLE role (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
);


-- =========================================
-- TABLE UTILISATEUR
-- =========================================

CREATE TABLE utilisateur (
    id SERIAL PRIMARY KEY,
    login VARCHAR(100) NOT NULL UNIQUE,
    mdp VARCHAR(255) NOT NULL,
    id_role INT NOT NULL,
    actif BOOLEAN NOT NULL DEFAULT TRUE,
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_utilisateur_role
        FOREIGN KEY (id_role) REFERENCES role(id)
);


-- =========================================
-- TABLE SEXE
-- =========================================

CREATE TABLE sexe (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
);


-- =========================================
-- TABLE PATIENT
-- =========================================

CREATE TABLE patient (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    numero_patient VARCHAR(30) NOT NULL UNIQUE,
    id_utilisateur INT UNIQUE,
    date_naissance DATE NOT NULL,
    id_sexe INT,
    adresse TEXT,
    telephone VARCHAR(30),
    email VARCHAR(150),
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_patient_utilisateur
        FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id),

    CONSTRAINT fk_patient_sexe
        FOREIGN KEY (id_sexe) REFERENCES sexe(id)
);


-- =========================================
-- TABLE MEDECIN
-- =========================================

CREATE TABLE medecin (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    specialite VARCHAR(100),
    id_utilisateur INT NOT NULL UNIQUE,
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_medecin_utilisateur
        FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id)
);