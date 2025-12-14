CREATE DATABASE bibliotheque
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE bibliotheque;
CREATE TABLE auteur (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE ouvrage (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titre VARCHAR(200) NOT NULL,
  disponible BOOLEAN NOT NULL DEFAULT TRUE,
  auteur_id INT NOT NULL,
  FOREIGN KEY (auteur_id)
    REFERENCES auteur(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;
CREATE TABLE abonne (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE
) ENGINE=InnoDB;
CREATE TABLE emprunt (
  ouvrage_id INT NOT NULL,
  abonne_id INT NOT NULL,
  date_debut DATE NOT NULL DEFAULT (CURRENT_DATE),
  date_fin DATE,
  PRIMARY KEY (ouvrage_id, abonne_id, date_debut),
  FOREIGN KEY (ouvrage_id)
    REFERENCES ouvrage(id)
    ON DELETE RESTRICT,
  FOREIGN KEY (abonne_id)
    REFERENCES abonne(id)
    ON DELETE CASCADE,
  CHECK (date_fin IS NULL OR date_fin >= date_debut)
) ENGINE=InnoDB;
ALTER TABLE ouvrage ADD INDEX (disponible);
ALTER TABLE emprunt ADD INDEX (date_fin);
INSERT INTO auteur (nom) VALUES ('Victor Hugo');
INSERT INTO ouvrage (titre, auteur_id) VALUES ('Les Misérables', 1);
INSERT INTO abonne (nom, email) VALUES ('Ali', 'ali@mail.com');
INSERT INTO emprunt (ouvrage_id, abonne_id, date_fin)
VALUES (1, 1, '2020-01-01');
SELECT * FROM auteur;
SELECT * FROM ouvrage;
SELECT * FROM abonne;
SELECT * FROM emprunt;
SELECT * FROM emprunt;
















