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
    libelle VARCHAR(100) NOT NULL UNIQUE,

    CONSTRAINT chk_role_libelle
        CHECK (TRIM(libelle) <> '')
);


-- =========================================
-- TABLE UTILISATEUR
-- =========================================

CREATE TABLE utilisateur (
    id SERIAL PRIMARY KEY,
    email VARCHAR(150) NOT NULL UNIQUE,
    mdp VARCHAR(255) NOT NULL,
    id_role INT NOT NULL,
    actif BOOLEAN NOT NULL DEFAULT TRUE,
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_utilisateur_role
        FOREIGN KEY (id_role)
        REFERENCES role(id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_utilisateur_email
        CHECK (TRIM(email) <> ''),

    CONSTRAINT chk_utilisateur_mdp
        CHECK (TRIM(mdp) <> '')
);


-- =========================================
-- TABLE SEXE
-- =========================================

CREATE TABLE sexe (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE,

    CONSTRAINT chk_sexe_libelle
        CHECK (TRIM(libelle) <> '')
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
        FOREIGN KEY (id_utilisateur)
        REFERENCES utilisateur(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_patient_sexe
        FOREIGN KEY (id_sexe)
        REFERENCES sexe(id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_patient_nom
        CHECK (TRIM(nom) <> ''),

    CONSTRAINT chk_patient_prenom
        CHECK (TRIM(prenom) <> ''),

    CONSTRAINT chk_patient_numero
        CHECK (TRIM(numero_patient) <> '')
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
        FOREIGN KEY (id_utilisateur)
        REFERENCES utilisateur(id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_medecin_nom
        CHECK (TRIM(nom) <> ''),

    CONSTRAINT chk_medecin_prenom
        CHECK (TRIM(prenom) <> '')
);

CREATE TABLE patient_medecin (
    id SERIAL PRIMARY KEY,
    id_patient INT NOT NULL,
    id_medecin INT NOT NULL,
    date_debut DATE NOT NULL DEFAULT CURRENT_DATE,
    date_fin DATE,

    CONSTRAINT fk_patient_medecin_patient
        FOREIGN KEY (id_patient)
        REFERENCES patient(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_patient_medecin_medecin
        FOREIGN KEY (id_medecin)
        REFERENCES medecin(id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_dates_suivi
        CHECK (date_fin IS NULL OR date_fin >= date_debut),

    CONSTRAINT uq_patient_medecin_date
        UNIQUE (id_patient, id_medecin, date_debut)
);