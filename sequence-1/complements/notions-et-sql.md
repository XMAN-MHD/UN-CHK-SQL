# Compléments du tuteur — du modèle relationnel à SQL

> **Ce fichier est complémentaire**, non une reproduction du cours officiel. Il clarifie certains points et propose des équivalents SQL illustratifs. Il ne remplace ni les 13 pages du support ni la progression prescrite.

## Glossaire essentiel
- **Contrainte d'intégrité :** règle que les données doivent respecter.
- **Clé étrangère :** attribut ou ensemble d'attributs référençant une clé appropriée dans une autre relation (ou dans la même relation).
- **Intégrité référentielle :** empêche les références incohérentes aux tuples d'une relation liée, sous réserve des règles de nullabilité et d'actions référentielles.
- **Cardinalité d'une relation :** nombre de tuples ; **degré :** nombre d'attributs.
- **Schéma ≠ instance :** structure durable de la relation versus données présentes à un instant donné.

## Attention à SQL et aux doublons
L'algèbre relationnelle classique utilise des **ensembles de tuples sans doublons**, mais SQL manipule souvent des **multiensembles** (doublons possibles). Par exemple :

```sql
SELECT Nom FROM Etudiant;           -- doublons éventuellement présents
SELECT DISTINCT Nom FROM Etudiant;  -- valeurs de Nom distinctes
```

## Correspondances indicatives

| Algèbre relationnelle | SQL (illustration) |
|---|---|
| Sélection σ | `SELECT * FROM ... WHERE condition` |
| Projection π | `SELECT DISTINCT colonne FROM ...` (pour la sémantique ensembliste) |
| Union ∪ | `UNION` (sans les doublons) |
| Intersection ∩ | `INTERSECT` (selon prise en charge par SGBD) |
| Différence − | `EXCEPT` (selon prise en charge par SGBD) |
| Produit cartésien × | `CROSS JOIN` |
| Jointure conditionnelle ⋈ | `JOIN ... ON ...` |
| Jointure naturelle ⋈ | `NATURAL JOIN` (à employer avec vigilance) |

Les formulations SQL dépendent des fonctions prises en charge par le SGBD. `NULL`, les doublons et la sémantique des opérations peuvent introduire des différences avec le modèle formel.

## Points pédagogiques à ne pas confondre
1. **Une clé candidate** doit être identifiante par règle de gestion ; trois valeurs distinctes dans un exemple ne suffisent pas à garantir l'unicité.
2. **Le produit cartésien** ne crée pas de vraies inscriptions ou associations métier ; seulement des combinaisons.
3. **La jointure naturelle** suppose que les attributs communs portant le même nom ont effectivement le même sens : sinon, définir explicitement la condition de jointure.
4. **Le TD1** demande des identifiants, des clés étrangères et des contraintes référentielles ; il sera corrigé lors d'une séance distincte.
5. **Notation de projection :** le support utilise `Q(...)`, alors que la notation mathématique fréquemment rencontrée est `π`. Présenter les deux sans modifier le texte officiel.

## Origine des figures
Se reporter au support officiel pour les figures de sélection/projection, les opérations ensemblistes, le produit cartésien et les jointures. Les captures archivées proviennent du ZIP partagé et sont conservées comme aide visuelle, sans valeur de source officielle supplémentaire.
