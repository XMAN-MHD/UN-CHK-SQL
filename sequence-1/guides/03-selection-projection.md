# Partie 3/7 — Sélection et projection (20 min)

**Référence :** support officiel, pp. 6–7, § 2.1.1–2.1.2.

## Sélection — 10 min
La **sélection** conserve les tuples (lignes) qui satisfont une condition. Notation : `σ_E(R)` (le support présente `σ(E)R`). Les attributs ne changent pas.

Exemple pédagogique : `PERSONNE(idPersonne, Nom, Age)` : `(2, Diop, 21)`, `(5, Fall, 19)`, `(7, Ndiaye, 24)`.

`σ_(idPersonne > 5)(PERSONNE)` ne retient que `(7, Ndiaye, 24)`.

Question orale : « Que change-t-on pour retenir les personnes de plus de 20 ans ? » → La **condition**.

## Projection — 7 min
La **projection** conserve certains **attributs** (colonnes), en supprimant les doublons du résultat.

- Le support emploie la notation `Q(Nom) PERSONNE`.
- La notation mathématique usuelle est `π_Nom(PERSONNE)`.

Sur l'exemple précédent, on obtient les noms `Diop`, `Fall`, `Ndiaye`.

**Attention :** deux personnes de même nom produiront un seul tuple `Nom` sous la sémantique ensembliste de l'algèbre relationnelle. En SQL, `SELECT Nom` n'élimine pas les doublons par défaut : utiliser `DISTINCT` si nécessaire (complément, hors support).

## Comparaison et conclusion — 3 min

| Sélection σ | Projection π / Q |
|---|---|
| Conserve certaines lignes | Conserve certaines colonnes |
| Condition logique | Liste d'attributs |
| Schéma inchangé | Schéma réduit |

**Transition :** « Après avoir manipulé une seule relation, passons aux opérations sur deux relations compatibles. »
