-- C2   Inventaire des films
SELECT * FROM FILM ORDER BY NumF;

-- C3   Durée strictement supérieure à 180
SELECT NumF,Titre FROM FILM WHERE Duree > 180 ORDER BY NumF;

-- C4   Genres différents
SELECT DISTINCT Genre FROM FILM ORDER BY Genre;

-- C5   Effectifs par genre
SELECT Genre,COUNT(*) AS nb FROM FILM GROUP BY Genre ORDER BY Genre;

-- C6   Tous les films les plus longs
SELECT Titre,Annee FROM FILM WHERE Duree=(SELECT MAX(Duree) FROM FILM);

-- C7   Paires de premiers rôles
SELECT DISTINCT a.NumA,b.NumA FROM DISTRIBUTION a
JOIN DISTRIBUTION b ON a.NumF=b.NumF AND a.NumA<b.NumA
WHERE a.RoleFilm='Premier' AND b.RoleFilm='Premier' ORDER BY 1,2;

-- C8   Personnes sans fonction
SELECT p.Nom FROM PERSONNE p
WHERE NOT EXISTS (SELECT 1 FROM ACTEUR a WHERE a.Agent=p.NumP)
AND NOT EXISTS (SELECT 1 FROM ACTEUR a WHERE a.NumA=p.NumP)
AND NOT EXISTS (SELECT 1 FROM FILM f WHERE f.Realisateur=p.NumP);

-- C9a   Réalisateurs interprètes, avec imbrication
SELECT DISTINCT p.Nom,p.Prenom FROM PERSONNE p WHERE EXISTS (
 SELECT 1 FROM FILM f JOIN DISTRIBUTION d ON d.NumF=f.NumF
 WHERE f.Realisateur=p.NumP AND d.NumA=p.NumP);

-- C9b   Variante par jointures
SELECT DISTINCT p.Nom,p.Prenom FROM PERSONNE p
JOIN FILM f ON f.Realisateur=p.NumP
JOIN DISTRIBUTION d ON d.NumF=f.NumF AND d.NumA=p.NumP;

-- C10a   Salaires par film, sous-requête
SELECT f.Titre,f.Annee,COALESCE((SELECT SUM(d.Salaire)
 FROM DISTRIBUTION d WHERE d.NumF=f.NumF),0) AS total
FROM FILM f JOIN PERSONNE p ON p.NumP=f.Realisateur
WHERE p.Nom='Spielberg' ORDER BY f.NumF;

-- C10b   Variante sans imbrication
SELECT f.Titre,f.Annee,COALESCE(SUM(d.Salaire),0) AS total
FROM FILM f JOIN PERSONNE p ON p.NumP=f.Realisateur
LEFT JOIN DISTRIBUTION d ON d.NumF=f.NumF WHERE p.Nom='Spielberg'
GROUP BY f.NumF,f.Titre,f.Annee ORDER BY f.NumF;

-- B1a   Soldes extrêmes par union
SELECT Num_Client FROM COMPTE WHERE Solde<1000
UNION SELECT Num_Client FROM COMPTE WHERE Solde>100000;

-- B1b   Variante par regroupement
SELECT Num_Client FROM COMPTE WHERE Solde<1000 OR Solde>100000
GROUP BY Num_Client;

-- B1c   Variante par appartenance
SELECT Num_Client FROM CLIENT WHERE Num_Client IN
(SELECT Num_Client FROM COMPTE WHERE Solde<1000 OR Solde>100000);

-- B2a   Aucune agence commune avec Moussa Ndiaye
SELECT c.Num_Client,c.Nom FROM CLIENT c WHERE NOT EXISTS (
 SELECT 1 FROM COMPTE x JOIN COMPTE y ON x.Num_Agence=y.Num_Agence
 JOIN CLIENT m ON m.Num_Client=y.Num_Client
 WHERE x.Num_Client=c.Num_Client AND m.Prenom='Moussa' AND m.Nom='Ndiaye');

-- B2b   Actif supérieur à tous ceux de Dakar
SELECT a.Nom FROM AGENCE a WHERE NOT EXISTS (
 SELECT 1 FROM AGENCE d WHERE d.Ville='Dakar' AND d.Actif>=a.Actif);

-- B2c   Moyennes supérieures à 10 000
SELECT Num_Agence,AVG(Solde) AS moyenne FROM COMPTE
GROUP BY Num_Agence HAVING AVG(Solde)>10000;

-- B2d   Clients sans ville à Pikine-Tally1
SELECT COUNT(DISTINCT c.Num_Client) AS nb FROM CLIENT c
JOIN COMPTE x ON x.Num_Client=c.Num_Client
JOIN AGENCE a ON a.Num_Agence=x.Num_Agence
WHERE a.Nom='Pikine-Tally1' AND c.Ville IS NULL;
