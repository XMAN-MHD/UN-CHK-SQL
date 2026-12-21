-- Distinguer structure et contenu
SELECT COUNT(*) AS avant FROM FILM;

-- Insérer un film sans ambiguïté
START TRANSACTION;
INSERT INTO FILM (NumF,Titre,Duree) VALUES (101,'Atelier',90);
SELECT NumF,Titre,Duree,Genre FROM FILM WHERE NumF=101;

-- Traduire une condition en WHERE
SELECT Titre,Duree FROM FILM WHERE Duree BETWEEN 180 AND 210 ORDER BY Duree,NumF;
SELECT Titre FROM FILM WHERE (Genre='SF' OR Genre='Drame') AND Duree>180;

-- Modifier uniquement la ligne prévue
SELECT NumF,Duree FROM FILM WHERE NumF=101;
UPDATE FILM SET Duree=Duree+5,Genre='Drame' WHERE NumF=101;
SELECT Titre,Duree,Genre FROM FILM WHERE NumF=101;

-- Supprimer et annuler dans le bac à sable
SELECT NumF FROM FILM WHERE NumF=101;
DELETE FROM FILM WHERE NumF=101;
SELECT COUNT(*) FROM FILM;
ROLLBACK;
SELECT COUNT(*) FROM FILM;

-- Projeter, trier et vérifier
SELECT Titre,Duree FROM FILM ORDER BY Duree DESC,Titre ASC;
SELECT DISTINCT Genre FROM FILM ORDER BY Genre;

-- Prévoir les lignes d’une jointure
SELECT f.Titre,d.NumA FROM FILM f JOIN DISTRIBUTION d ON d.NumF=f.NumF WHERE f.NumF=1;

-- Comprendre les agrégats
SELECT f.NumF,COUNT(*) AS lignes,COUNT(d.NumA) AS acteurs FROM FILM f LEFT JOIN DISTRIBUTION d ON f.NumF=d.NumF GROUP BY f.NumF ORDER BY f.NumF;

-- Choisir entre WHERE et HAVING
SELECT Genre,COUNT(*) AS nb FROM FILM WHERE Duree>=100 GROUP BY Genre HAVING COUNT(*)>=2 ORDER BY nb DESC;

-- Tester une appartenance ou une absence
SELECT NumA FROM ACTEUR WHERE Agent IS NULL;
SELECT p.NumP FROM PERSONNE p WHERE NOT EXISTS (SELECT 1 FROM ACTEUR a WHERE a.Agent=p.NumP);

-- Combiner deux listes
SELECT NumA FROM ACTEUR UNION SELECT Realisateur FROM FILM;
SELECT NumA FROM ACTEUR WHERE NumA IN (SELECT Realisateur FROM FILM);

-- Évaluation et préparation au TD
SELECT Num_Agence,SUM(Solde) AS total FROM COMPTE GROUP BY Num_Agence HAVING SUM(Solde)>20000;
