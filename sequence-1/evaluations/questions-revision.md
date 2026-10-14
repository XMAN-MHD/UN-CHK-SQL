# Mini-évaluation orale — Séquence 1

**Utilisation :** 8 questions rapides pendant les **8 minutes** de vérification finale. Ce n'est **pas** le TD1. Les réponses se trouvent en fin de fiche.

1. **Tuple :** dans une relation, un tuple est-il une ligne, une colonne ou un schéma ?
2. **Clés :** quelle est la définition d'une clé candidate ?
3. **Sélection :** comment obtenir les étudiants âgés de plus de 20 ans ?
4. **Projection :** comment ne conserver que les attributs `Nom` et `Matricule` ?
5. **Intersection :** si R1 = {A, B, C} et R2 = {B, C, D}, que vaut R1 ∩ R2 ?
6. **Différence :** avec ces ensembles, que valent R1 − R2 et R2 − R1 ?
7. **Produit cartésien :** R1 contient 6 tuples, R2 en contient 4 : combien de combinaisons ?
8. **Jointure naturelle :** que deviennent les attributs de même nom utilisés pour joindre les relations ?

---

## Corrigé pour le tuteur

1. **Une ligne**, représentant une occurrence de la relation.
2. **Une super-clé minimale**.
3. **Une sélection** avec une condition sur l'âge (par exemple `σ_(Age>20)(ETUDIANT)`).
4. **Une projection** sur ces deux attributs.
5. **{B, C}**.
6. **R1 − R2 = {A}** ; **R2 − R1 = {D}**. La différence n'est pas commutative.
7. **24 tuples** (`6 × 4`).
8. Ils servent à établir les **égalités** ; les attributs communs sont **fusionnés** dans le résultat.

> Les petits ensembles {A, B, C, D} servent seulement à illustrer les opérations : en algèbre relationnelle, il faut également vérifier la compatibilité des schémas.
