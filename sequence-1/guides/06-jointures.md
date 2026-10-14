# Partie 6/7 — Jointure et jointure naturelle (25 min)

**Référence :** support officiel, pp. 11–13, § 2.3.2 (figures 12–14).

## Jointure conditionnelle — 11 min
La jointure combine uniquement les tuples de R1 et R2 qui satisfont **une condition E** :

`R1 ⋈_E R2 = σ_E(R1 × R2)`.

Exemple pédagogique : `PERSONNE(id, Nom, age)` : `(1, Awa, 20)`, `(2, Moussa, 22)`, `(3, Fatou, 20)` ; `CADEAU(code, Objet, age)` : `(101, Livre, 20)`, `(102, Stylo, 22)`, `(103, Sac, 25)`.

Condition : `PERSONNE.age = CADEAU.age`.

Le produit cartésien forme 9 combinaisons. La jointure retient **3 associations** : Awa–Livre, Moussa–Stylo, Fatou–Livre. Sans personne de 25 ans, « Sac » n'apparaît pas.

La jointure conditionnelle générale conserve les colonnes des deux relations (on peut désambiguïser les attributs de même nom par leur relation d'origine).

## Jointure naturelle — 9 min
La jointure naturelle `R1 ⋈ R2` utilise les **égalités entre tous les attributs de même nom**, puis fusionne les colonnes communes dans le résultat. Dans l'exemple précédent, `age` est le seul attribut commun : il ne figure **qu'une fois** dans le résultat.

Attention : si les deux relations partagent **plusieurs** attributs de même nom, **tous** interviennent dans la jointure naturelle non qualifiée. Le support discute aussi l'intérêt d'indiquer explicitement les attributs de jointure.

## Synthèse — 5 min

| Opération | Résultat |
|---|---|
| Produit cartésien | Toutes les combinaisons |
| Jointure conditionnelle | Combinaisons respectant E |
| Jointure naturelle | Égalités entre colonnes communes, fusionnées dans le résultat |

Questions orales :
1. La jointure est-elle nécessairement de taille `n × m` ? **Non**, seules les combinaisons satisfaisant E sont retenues.
2. Pourquoi « Sac » n'apparaît-il pas dans l'exemple ? **Aucune personne n'a 25 ans.**
3. Que faire si deux attributs partagent un nom mais pas le même sens ? **Éviter une jointure naturelle automatique inadaptée ; expliciter la condition.**
