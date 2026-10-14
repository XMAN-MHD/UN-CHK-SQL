# Partie 5/7 — Produit cartésien (10 min)

**Référence :** support officiel, p. 10, § 2.3.1 (figure 11).

## Définition
`R1 × R2` produit **toutes les combinaisons** entre les tuples des deux relations, sans condition de correspondance.

## Exemple pédagogique

`ETUDIANT` = `{(E01, Diop), (E02, Fall)}` (2 tuples)

`MATIERE` = `{(M01, SQL), (M02, JavaScript), (M03, Réseaux)}` (3 tuples)

Résultat : **6 tuples**, chacun des deux étudiants associé à chacune des trois matières.

`Card(R1 × R2) = Card(R1) × Card(R2)` (ici `2 × 3 = 6`). Si l'une des relations est vide, le résultat est vide.

## Vigilance pédagogique
Une combinaison dans un produit cartésien **ne prouve pas** l'existence d'une véritable inscription de l'étudiant à la matière.

## Animation (2 + 2 + 4 + 2 min)
1. Question : 2 étudiants × 3 matières → combien ?
2. Définition et formule.
3. Explication des 6 couples.
4. Transition : « Comment ne garder que les combinaisons qui respectent une condition ? »
