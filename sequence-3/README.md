# Séquence 3 — Manipuler et interroger les données

Licence 2 IDA · Semestre 3 · Tutorat de Mouhamed Moustapha Diouf (Tuteur 2MD). Ressources pédagogiques complémentaires non officielles.

## Parcours V2

[Table de correspondance avec le cours officiel](progression.md) · 29 activités guidées. Les tableaux montrent les sorties des requêtes de lecture sur les données de test.


| Étape | Activité | Documents |
|---|---|---|
| Séance 1 · 2 h · 15 pages | INSERT simple et multiple, WHERE, UPDATE, DELETE, transactions, SELECT ALL, DISTINCT, tri et alias | [Guide PDF](seances/Seance_1_DML_Tuteur_2MD.pdf) · [Word](seances/Seance_1_DML_Tuteur_2MD.docx) |
| Séance 2 · 2 h · 16 pages | Jointures, agrégats, groupes, NULL, ensembles et sous-requêtes | [Guide PDF](seances/Seance_2_DML_Tuteur_2MD.pdf) · [Word](seances/Seance_2_DML_Tuteur_2MD.docx) |
| Entraînement autonome | Deux ateliers supplémentaires sans solutions | [PDF](TD3/Ateliers_etudiants.pdf) · [Word](TD3/Ateliers_etudiants.docx) |
| TD 3 · séance distincte | CINÉMA et BANQUE | [Corrigé commenté PDF](TD3/Corrige_TD3_Tuteur_2MD.pdf) · [Word](TD3/Corrige_TD3_Tuteur_2MD.docx) |

## Prise en main

1. Dans MySQL 8.4, créer une base vide réservée au TP, par exemple avec `CREATE DATABASE tp3_ida;` puis `USE tp3_ida;`. Utiliser InnoDB. En cas de nom déjà utilisé, choisir un autre nom libre.
2. Charger une seule fois [la structure et les données fictives](scripts/01_donnees.sql). Vérifier 10 films et 12 participations. Les deux exercices partagent la même base.
3. Lancer les [démonstrations](scripts/02_demonstrations.sql) dans l’ordre et dans la même connexion, sans transaction déjà ouverte. La première manipulation est annulée par ROLLBACK.
4. Résoudre les exercices avant de consulter [les 18 requêtes commentées](scripts/03_corrige.sql). C1 correspond aux insertions du premier fichier. Pour comparer les variantes, vérifier aussi les ex æquo et les films sans distribution.

Les requêtes et résultats ont été contrôlés sous SQLite avec les clés étrangères activées et BEGIN à la place de START TRANSACTION. Aucun test sur serveur MySQL n’a été effectué. Les exemples propres à MySQL présentés en complément dans le PDF sont à tester dans cet environnement.

## Repères du tuteur

Pour le TD, prévoir 10 min de vérification, 50 min pour CINÉMA, 40 min pour BANQUE et 20 min de mise en commun. Demander aux étudiants d’expliquer pourquoi les paires inversées disparaissent et pourquoi un client possédant deux comptes ne doit être compté qu’une fois.

Le cours de référence du Dr I. Gaye et la fiche institutionnelle sont à consulter dans l’espace pédagogique de l’UN-CHK. La fiche FicheTPSEQ3 porte un en-tête de séquence 2. La numérotation du corrigé suit ses exercices de manipulation de données. Les deux originaux restent hors de ce dépôt.
