# Partie 2/7 — Modèle relationnel (25 min)

**Référence :** support officiel, pp. 2–5, chap. 1.

## Vocabulaire à maîtriser
- **Relation :** ensemble de tuples décrits par des attributs.
- **Attribut :** propriété (colonne dans la représentation tabulaire).
- **Tuple :** occurrence (ligne).
- **Domaine :** ensemble des valeurs possibles d'un attribut.
- **Schéma :** structure de la relation, ex. `ETUDIANT(Matricule, Nom, Age)`.
- **Instance :** les tuples effectivement présents à un instant donné.
- **Degré :** nombre d'attributs ; **cardinalité :** nombre de tuples.
- **Super-clé :** ensemble d'attributs identifiant un tuple de façon unique.
- **Clé candidate :** super-clé minimale.
- **Clé primaire :** clé candidate choisie comme identifiant.

## Exemple pédagogique (hors support)

| Matricule | Nom | Age |
|---|---|---:|
| E001 | Diop | 22 |
| E002 | Fall | 20 |
| E003 | Ndiaye | 23 |

La relation a **3 attributs** (degré 3) et **3 tuples** (cardinalité 3). Si le matricule est garanti unique, `{Matricule}` peut servir de clé primaire. La présence fortuite de noms différents dans cette petite instance ne prouve pas que `Nom` est une clé.

## Répartition
- 5 min : relation, attribut, tuple ; illustration.
- 7 min : domaine, degré, cardinalité.
- 3 min : schéma et instance.
- 7 min : super-clé, clé candidate, clé primaire.
- 3 min : schéma de base relationnelle et intégrité.

## Questions orales
1. Si on ajoute un étudiant, le degré change-t-il ? **Non.**
2. `{Matricule, Nom}` est-elle une super-clé lorsque `Matricule` identifie seul ? **Oui**, mais pas minimale.
3. Qu'est-ce qu'une clé primaire ? **Une clé candidate retenue.**

## Transition
« Maintenant que nous savons décrire une relation, voyons comment y sélectionner des lignes et des colonnes. »
