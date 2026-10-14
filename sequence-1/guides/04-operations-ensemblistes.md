# Partie 4/7 — Union, intersection et différence (15 min)

**Référence :** support officiel, pp. 8–10, § 2.2.

## Précondition — 2 min
Les relations doivent être compatibles pour les opérations ensemblistes : attributs correspondants et domaines compatibles (le support parle de relations de même schéma). Le résultat ne contient pas de doublons.

## Exemple commun (données fictives)

`R1(Matricule, Nom)` : `(101, Diop)`, `(102, Fall)`, `(103, Sarr)`.

`R2(Matricule, Nom)` : `(102, Fall)`, `(103, Sarr)`, `(104, Ndiaye)`.

## Union — 4 min
`R1 ∪ R2` rassemble **tous les tuples distincts**, ici les matricules 101, 102, 103 et 104. Opération **commutative**.

## Intersection — 3 min
`R1 ∩ R2` conserve **les tuples communs**, ici `(102, Fall)` et `(103, Sarr)`. Opération **commutative**.

## Différence — 4 min
`R1 − R2` conserve `(101, Diop)` ; `R2 − R1` conserve `(104, Ndiaye)`. Opération **non commutative** : l'ordre change la question.

## Synthèse — 2 min
- **Union** : tous (sans doublon).
- **Intersection** : communs.
- **Différence** : présents à gauche, absents à droite.

Question orale : « Si R2 est vide, que vaut R1 − R2 ? » → **R1.**
