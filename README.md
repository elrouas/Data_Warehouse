#  Business Intelligence - Conception de Cube OLAP (Foodmart)

##  Présentation du Projet
Ce projet porte sur la mise en place d'une solution décisionnelle complète, de la consolidation d'un entrepôt de données (Data Warehouse) à la création d'un cube multidimensionnel pour l'analyse des ventes.

##  Architecture & Méthodologie
1. **Consolidation Data Warehouse :** Fusion et nettoyage de multiples tables de faits MySQL pour générer une table de faits unique et optimisée : `sales_fact_projetDW`.
2. **Modélisation Multidimensionnelle :** Conception du schéma logique (Dimensions, Hiérarchies, Mesures) pour répondre aux besoins d'analyse métier.
3. **Implémentation OLAP :** Utilisation de **Mondrian Schema Workbench** pour construire le cube et permettre des analyses de type *Drill-down* et *Roll-up*.

##  Stack Technique
* **Base de données :** MySQL (Entrepôt de données).
* **Outil OLAP :** Mondrian Schema Workbench.
* **Dataset :** Foodmart (Données de vente au détail).
* **Concepts :** Modèle en étoile (Star Schema), ETL, Mesures calculées, Dimensions temporelles.

##  Analyses Réalisées
* Étude des tendances de ventes par catégories de produits.
* Analyse de la performance géographique et temporelle.
* Visualisation des indicateurs clés de performance (KPIs) via le cube.

## Auteur : Lila ROUAS / Melissa MADOUR
