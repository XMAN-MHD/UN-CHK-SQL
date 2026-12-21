-- MySQL 8.4, schéma de TP vide uniquement. Données fictives.
-- Si une table existe déjà, arrêter et choisir une nouvelle base.
CREATE TABLE PERSONNE(NumP INT PRIMARY KEY, Prenom VARCHAR(40), Nom VARCHAR(40), DateNais DATE);
CREATE TABLE ACTEUR(NumA INT PRIMARY KEY, Agent INT, Specialite VARCHAR(30), Taille INT, Poids INT,
 FOREIGN KEY(NumA) REFERENCES PERSONNE(NumP), FOREIGN KEY(Agent) REFERENCES PERSONNE(NumP));
CREATE TABLE FILM(NumF INT PRIMARY KEY,Titre VARCHAR(60),Genre VARCHAR(30),Annee INT,Duree INT,
 Budget INT,Realisateur INT,Salaire_Real INT, FOREIGN KEY(Realisateur) REFERENCES PERSONNE(NumP));
CREATE TABLE DISTRIBUTION(NumF INT,NumA INT,RoleFilm VARCHAR(30),Salaire INT NOT NULL,
 PRIMARY KEY(NumF,NumA),FOREIGN KEY(NumF) REFERENCES FILM(NumF),FOREIGN KEY(NumA) REFERENCES ACTEUR(NumA));
INSERT INTO PERSONNE (NumP,Prenom,Nom) VALUES
(1,'Awa','Ba'),(2,'Omar','Dia'),(3,'Soda','Fall'),(4,'Ali','Sy'),(5,'Amy','Ka'),
(6,'Pape','Lo'),(7,'Rama','Sow'),(8,'Mame','Ndao'),(9,'Lily','Diop'),(10,'Adama','Seck'),
(11,'Eva','Fox'),(12,'Steven','Spielberg'),(13,'Jean','Gueye'),(14,'Anna','Kane');
INSERT INTO ACTEUR (NumA,Agent) VALUES
(1,11),(2,11),(3,11),(4,11),(5,11),(6,11),(7,11),(8,11),(9,11),(10,NULL);
INSERT INTO FILM (NumF,Titre,Genre,Annee,Duree,Realisateur) VALUES
(1,'Rives','Drame',2021,190,1),(2,'Lune','SF',2022,210,12),(3,'Escale','Drame',2023,210,12),
(4,'Le pont','Drame',2020,180,12),(5,'Retour','SF',2024,95,3),(6,'Marche','Comedie',2024,85,2),
(7,'Miroir','SF',2025,100,4),(8,'Jardin','Comedie',2021,92,3),
(9,'Transit','Drame',2020,110,1),(10,'Midi','Comedie',2023,105,4);
INSERT INTO DISTRIBUTION VALUES
(1,1,'Premier',100),(1,2,'Premier',120),(1,3,'Premier',80),(2,1,'Premier',200),
(2,2,'Premier',200),(2,4,'Second',50),(3,5,'Premier',300),(5,3,'Second',90),
(6,7,'Premier',110),(7,8,'Premier',100),(8,9,'Premier',100),(9,10,'Premier',80);
CREATE TABLE AGENCE(Num_Agence INT PRIMARY KEY,Nom VARCHAR(40),Ville VARCHAR(40),Actif INT NOT NULL);
CREATE TABLE CLIENT(Num_Client INT PRIMARY KEY,Nom VARCHAR(40),Prenom VARCHAR(40),Ville VARCHAR(40));
CREATE TABLE COMPTE(Num_Compte INT PRIMARY KEY,Num_Agence INT NOT NULL,Num_Client INT NOT NULL,Solde DECIMAL(12,2),
 FOREIGN KEY(Num_Agence) REFERENCES AGENCE(Num_Agence),FOREIGN KEY(Num_Client) REFERENCES CLIENT(Num_Client));
CREATE TABLE EMPRUNT(Num_Emprunt INT PRIMARY KEY,Num_Agence INT,Num_Client INT,Montant DECIMAL(12,2),
 FOREIGN KEY(Num_Agence) REFERENCES AGENCE(Num_Agence),FOREIGN KEY(Num_Client) REFERENCES CLIENT(Num_Client));
INSERT INTO AGENCE VALUES (1,'Centre','Dakar',500),(2,'Nord','Dakar',800),(3,'Pikine-Tally1','Pikine',900),(4,'Sud','Thies',800);
INSERT INTO CLIENT VALUES (1,'Ndiaye','Moussa','Dakar'),(2,'Ka','Awa',NULL),(3,'Ba','Omar','Thies'),
(4,'Sy','Mame',NULL),(5,'Faye','Ali','Dakar'),(6,'Dia','Soda','Dakar');
INSERT INTO COMPTE VALUES (1,1,1,500),(2,2,1,1000),(3,3,2,200),(4,3,2,110000),
(5,1,3,19500),(6,3,3,100000),(7,3,4,900),(8,4,6,30000);
INSERT INTO EMPRUNT VALUES (1,1,1,15000);
