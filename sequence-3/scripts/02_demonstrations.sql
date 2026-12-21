-- MySQL 8.4 / InnoDB. Base de TP vide chargée avec 01_donnees.sql.
-- Utiliser une connexion dédiée sans transaction ouverte et suivre chaque séance dans l’ordre.

-- Séance 1 / Du schéma aux lignes
SELECT COUNT(*) AS films FROM FILM;

-- Séance 1 / INSERT simple
START TRANSACTION;
INSERT INTO FILM(Titre,NumF,Duree) VALUES ('Atelier',101,90);
SELECT NumF,Titre,Duree,Genre FROM FILM WHERE NumF=101;

-- Séance 1 / INSERT multiple et contraintes
INSERT INTO FILM(NumF,Titre,Duree,Realisateur) VALUES (102,'Soleil',95,1),(103,'Vent',110,2);
SELECT NumF,Titre,Realisateur FROM FILM WHERE NumF>=101 ORDER BY NumF;

-- Séance 1 / WHERE et comparaisons
SELECT Titre,Duree FROM FILM WHERE Duree>180 ORDER BY NumF;

-- Séance 1 / BETWEEN et logique booléenne
SELECT Titre,Duree FROM FILM WHERE (Genre='SF' OR Genre='Drame') AND Duree BETWEEN 180 AND 210 AND NOT (Annee=2021) ORDER BY NumF;

-- Séance 1 / LIKE et caractères génériques
SELECT Titre FROM FILM WHERE Titre LIKE 'M____e';
SELECT Titre FROM FILM WHERE Titre LIKE 'M%' ORDER BY Titre;

-- Séance 1 / UPDATE ciblé
SELECT NumF,Duree FROM FILM WHERE NumF=101;
UPDATE FILM SET Duree=Duree+5,Genre='Drame' WHERE NumF=101;
SELECT NumF,Duree,Genre FROM FILM WHERE NumF=101;

-- Séance 1 / UPDATE sur un ensemble
SELECT NumF FROM FILM WHERE NumF BETWEEN 102 AND 103 ORDER BY NumF;
UPDATE FILM SET Genre='SF' WHERE NumF BETWEEN 102 AND 103;
SELECT Titre,Genre FROM FILM WHERE NumF>=101 ORDER BY NumF;

-- Séance 1 / DELETE et annulation
SELECT NumF FROM FILM WHERE NumF IN (102,103) ORDER BY NumF;
DELETE FROM FILM WHERE NumF IN (102,103);
SELECT COUNT(*) AS restant FROM FILM;
ROLLBACK;
SELECT COUNT(*) AS initial FROM FILM;

-- Séance 1 / SELECT et projection
SELECT Titre,Annee FROM FILM WHERE Annee>=2024 ORDER BY NumF;

-- Séance 1 / ALL et DISTINCT
SELECT ALL Genre FROM FILM WHERE NumF<=4 ORDER BY Genre;
SELECT DISTINCT Genre FROM FILM WHERE NumF<=4 ORDER BY Genre;

-- Séance 1 / ORDER BY et ex æquo
SELECT Titre,Duree FROM FILM WHERE Duree>=180 ORDER BY Duree DESC,Titre ASC;

-- Séance 1 / Alias de colonne et de table
SELECT f.Titre AS film,ROUND(f.Duree/60.0,2) AS heures FROM FILM AS f WHERE f.NumF<=3 ORDER BY heures DESC,film;

-- Séance 1 / Évaluation individuelle
SELECT Titre,Duree AS minutes FROM FILM WHERE Genre='SF' AND Duree BETWEEN 90 AND 120 ORDER BY minutes DESC;

-- Séance 2 / Rappel et produit cartésien
SELECT COUNT(*) AS couples FROM FILM CROSS JOIN DISTRIBUTION;

-- Séance 2 / Jointure interne et équi-jointure
SELECT f.Titre,d.NumA FROM FILM f INNER JOIN DISTRIBUTION d ON f.NumF=d.NumF WHERE f.NumF=1 ORDER BY d.NumA;

-- Séance 2 / Jointure naturelle
SELECT Titre,NumA FROM FILM NATURAL JOIN DISTRIBUTION WHERE NumF=2 ORDER BY NumA;
SELECT Titre,NumA FROM FILM JOIN DISTRIBUTION USING(NumF) WHERE NumF=2 ORDER BY NumA;

-- Séance 2 / Jointure externe gauche
SELECT f.NumF,f.Titre,d.NumA FROM FILM f LEFT JOIN DISTRIBUTION d ON f.NumF=d.NumF WHERE d.NumF IS NULL ORDER BY f.NumF;

-- Séance 2 / COUNT et valeurs absentes
SELECT f.NumF,COUNT(*) AS lignes,COUNT(d.NumA) AS acteurs FROM FILM f LEFT JOIN DISTRIBUTION d ON f.NumF=d.NumF WHERE f.NumF IN (1,4) GROUP BY f.NumF ORDER BY f.NumF;

-- Séance 2 / SUM, AVG, MIN et MAX
SELECT SUM(Salaire) AS total,AVG(Salaire) AS moyenne,MIN(Salaire) AS mini,MAX(Salaire) AS maxi FROM DISTRIBUTION WHERE NumF=2;

-- Séance 2 / GROUP BY et niveau de détail
SELECT Genre,COUNT(*) AS films,MAX(Duree) AS maximum FROM FILM GROUP BY Genre ORDER BY Genre;

-- Séance 2 / WHERE ou HAVING ?
SELECT Genre,COUNT(*) AS nb FROM FILM WHERE Duree>=100 GROUP BY Genre HAVING COUNT(*)>=2 ORDER BY nb DESC;

-- Séance 2 / IN et NOT IN
SELECT Titre FROM FILM WHERE NumF<=4 AND Genre IN ('SF','Comedie');
SELECT Titre FROM FILM WHERE NumF<=4 AND Genre NOT IN ('SF','Comedie') ORDER BY NumF;

-- Séance 2 / IS NULL et IS NOT NULL
SELECT NumA FROM ACTEUR WHERE Agent IS NULL;
SELECT COUNT(*) AS connus FROM ACTEUR WHERE Agent IS NOT NULL;

-- Séance 2 / Sous-requête et piège de NOT IN
SELECT COUNT(*) AS naif FROM PERSONNE WHERE NumP NOT IN (SELECT Agent FROM ACTEUR);
SELECT COUNT(*) AS corrige FROM PERSONNE WHERE NumP NOT IN (SELECT Agent FROM ACTEUR WHERE Agent IS NOT NULL);

-- Séance 2 / EXISTS et NOT EXISTS
SELECT COUNT(*) AS avec_acteurs FROM FILM f WHERE EXISTS (SELECT 1 FROM DISTRIBUTION d WHERE d.NumF=f.NumF);
SELECT f.Titre FROM FILM f WHERE NOT EXISTS (SELECT 1 FROM DISTRIBUTION d WHERE d.NumF=f.NumF) ORDER BY f.NumF;

-- Séance 2 / UNION et UNION ALL
SELECT NumA FROM DISTRIBUTION WHERE NumF=1 UNION SELECT NumA FROM DISTRIBUTION WHERE NumF=2 ORDER BY NumA;
SELECT NumA FROM DISTRIBUTION WHERE NumF=1 UNION ALL SELECT NumA FROM DISTRIBUTION WHERE NumF=2 ORDER BY NumA;

-- Séance 2 / INTERSECT et EXCEPT
SELECT NumA FROM DISTRIBUTION WHERE NumF=1 INTERSECT SELECT NumA FROM DISTRIBUTION WHERE NumF=2 ORDER BY NumA;
SELECT NumA FROM DISTRIBUTION WHERE NumF=1 EXCEPT SELECT NumA FROM DISTRIBUTION WHERE NumF=2 ORDER BY NumA;

-- Séance 2 / Évaluation de sortie
SELECT Num_Agence,SUM(Solde) AS total FROM COMPTE GROUP BY Num_Agence HAVING SUM(Solde)>20000 ORDER BY Num_Agence;
