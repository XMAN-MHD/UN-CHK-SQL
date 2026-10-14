-- Exemples facultatifs / complémentaires, NON exigés par la séquence 1.
-- À exécuter uniquement dans un environnement de test ; adapter au SGBD.
-- Notions : sélection, projection, union, intersection, différence, produit cartésien, jointure.

CREATE TABLE Etudiant (
    Matricule VARCHAR(8) PRIMARY KEY,
    Nom VARCHAR(40) NOT NULL,
    Age INTEGER NOT NULL
);

CREATE TABLE Matiere (
    Code VARCHAR(8) PRIMARY KEY,
    Libelle VARCHAR(40) NOT NULL
);

CREATE TABLE Inscription (
    Matricule VARCHAR(8) NOT NULL,
    Code VARCHAR(8) NOT NULL,
    PRIMARY KEY (Matricule, Code),
    FOREIGN KEY (Matricule) REFERENCES Etudiant(Matricule),
    FOREIGN KEY (Code) REFERENCES Matiere(Code)
);

INSERT INTO Etudiant VALUES ('E01', 'Diop', 22), ('E02', 'Fall', 20), ('E03', 'Ndiaye', 23);
INSERT INTO Matiere VALUES ('M01', 'SQL'), ('M02', 'JavaScript'), ('M03', 'Reseaux');
INSERT INTO Inscription VALUES ('E01','M01'), ('E02','M01'), ('E02','M02');

-- SELECTION : lignes qui respectent une condition
SELECT * FROM Etudiant WHERE Age > 20;

-- PROJECTION ENSEMBLISTE : DISTINCT evite les doublons
SELECT DISTINCT Nom FROM Etudiant;

-- PRODUIT CARTESIEN : 3 etudiants x 3 matieres = 9 combinaisons
SELECT e.Matricule, m.Code FROM Etudiant e CROSS JOIN Matiere m;

-- JOINTURE CONDITIONNELLE : inscriptions effectivement enregistrees
SELECT e.Nom, m.Libelle
FROM Etudiant e
JOIN Inscription i ON e.Matricule = i.Matricule
JOIN Matiere m ON m.Code = i.Code;

-- UNION : tous les matricules inscrits à M01 ou M02, sans doublons
SELECT Matricule FROM Inscription WHERE Code = 'M01'
UNION
SELECT Matricule FROM Inscription WHERE Code = 'M02';

-- INTERSECTION : inscrits aux deux matieres (non disponible partout)
SELECT Matricule FROM Inscription WHERE Code = 'M01'
INTERSECT
SELECT Matricule FROM Inscription WHERE Code = 'M02';

-- DIFFERENCE : inscrits à M01 et pas à M02 (non disponible partout)
SELECT Matricule FROM Inscription WHERE Code = 'M01'
EXCEPT
SELECT Matricule FROM Inscription WHERE Code = 'M02';
