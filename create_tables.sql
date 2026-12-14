CREATE DATABASE IF NOT EXISTS livraison CHARACTER SET utf8mb4;
USE livraison;

DROP TABLE IF EXISTS param_salaire, versement_min, panne, tournee, trajet, zone, depot, livreur, moto;

CREATE TABLE moto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE livreur (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);

CREATE TABLE depot (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE zone (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE trajet (
    id INT AUTO_INCREMENT PRIMARY KEY,
    depot_id INT NOT NULL,
    zone_id INT NOT NULL,
    distance_km DECIMAL(6,2) NOT NULL CHECK (distance_km > 0),
    UNIQUE (depot_id, zone_id),
    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (zone_id) REFERENCES zone(id)
);

CREATE TABLE tournee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    livreur_id INT NOT NULL,
    trajet_id INT NOT NULL,
    debut DATETIME NOT NULL,
    fin DATETIME NOT NULL,
    recette DECIMAL(12,2) NOT NULL CHECK (recette >= 0),
    carburant DECIMAL(12,2) NOT NULL CHECK (carburant >= 0),
    CHECK (fin > debut),
    FOREIGN KEY (moto_id) REFERENCES moto(id),
    FOREIGN KEY (livreur_id) REFERENCES livreur(id),
    FOREIGN KEY (trajet_id) REFERENCES trajet(id)
);

CREATE TABLE panne (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NULL,
    CHECK (date_fin IS NULL OR date_fin >= date_debut),
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);

CREATE TABLE versement_min (
    id INT AUTO_INCREMENT PRIMARY KEY,
    moto_id INT NOT NULL,
    montant DECIMAL(12,2) NOT NULL,
    date_effet DATE NOT NULL,
    UNIQUE (moto_id, date_effet),
    FOREIGN KEY (moto_id) REFERENCES moto(id)
);

CREATE TABLE param_salaire (
    id INT AUTO_INCREMENT PRIMARY KEY,
    taux_haut DECIMAL(5,2) NOT NULL,
    taux_bas DECIMAL(5,2) NOT NULL,
    date_effet DATE NOT NULL UNIQUE
);
