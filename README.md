# 🛒 E-Commerce Data Platform

**Plateforme de Data Engineering de bout en bout avec Databricks, PySpark, dbt et Power BI.**

---

## 📌 Présentation du projet

**E-Commerce Data Platform** est un projet de Data Engineering réalisé à partir du jeu de données public [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

L'objectif est de concevoir une plateforme de données permettant de collecter, nettoyer, transformer, tester et analyser des données e-commerce afin de produire des indicateurs métiers exploitables dans Power BI.

Le projet repose sur une architecture **Medallion (Bronze, Silver, Gold)** avec deux parcours de transformation à partir de la couche Silver :

* Une branche analytique Gold construite avec PySpark.
* Une branche de modélisation dbt destinée à alimenter Power BI.

## 🎯 Objectifs

* Ingérer des données issues de fichiers CSV.
* Mettre en place une architecture Medallion.
* Nettoyer et transformer les données avec PySpark.
* Contrôler la qualité et la cohérence des données.
* Construire des modèles analytiques avec dbt et SQL.
* Créer des indicateurs de performance commerciale.
* Visualiser les résultats dans Power BI.

## 🏗️ Architecture technique

Le projet suit une architecture en plusieurs étapes :

```mermaid
flowchart TD
    A["Données sources Olist<br/>9 fichiers CSV"] --> B["Databricks"]
    B --> C["Bronze<br/>9 tables Delta"]
    C --> D["Silver<br/>9 tables nettoyées"]

    D --> E["Gold - PySpark<br/>7 tables analytiques"]
    D --> F["dbt Core<br/>9 Staging + 2 Intermediate + 6 Marts"]
    F --> G["Power BI<br/>Dashboard analytique"]

    style A fill:#e8f0fe,stroke:#4285f4,color:#000
    style B fill:#e8f0fe,stroke:#4285f4,color:#000
    style C fill:#cd7f32,stroke:#8b4513,color:#fff
    style D fill:#c0c0c0,stroke:#666,color:#000
    style E fill:#ffd700,stroke:#b8860b,color:#000
    style F fill:#d6eaff,stroke:#4285f4,color:#000
    style G fill:#e8d5f5,stroke:#8e44ad,color:#000
```

## 🧰 Technologies utilisées

| Technologie   | Utilisation                         |
| :------------ | :---------------------------------- |
| Python        | Traitement des données              |
| PySpark       | Ingestion et transformation         |
| Databricks    | Environnement de traitement         |
| Delta Lake    | Stockage des tables                 |
| Unity Catalog | Organisation et gestion des données |
| SQL           | Requêtes et transformations         |
| dbt Core      | Modélisation analytique et tests    |
| Power BI      | Visualisation et reporting          |
| Git / GitHub  | Gestion de versions et portfolio    |

## 🗂️ Organisation des données

### 1. Bronze — Données brutes

Ingestion des 9 fichiers CSV Olist dans Databricks et création de tables au format Delta.

Cette couche conserve les données sources afin de garantir la traçabilité des traitements.

### 2. Silver — Données nettoyées

Préparation des données avec PySpark :

* Nettoyage des champs textuels.
* Gestion des valeurs manquantes.
* Suppression des doublons exacts lorsque cela est pertinent.
* Conversion et harmonisation des types.
* Vérification des clés et de la cohérence des données.

La couche Silver contient 9 tables nettoyées et préparées pour les transformations analytiques.

### 3. Gold — Données analytiques

Création de 7 tables agrégées avec PySpark :

| Table                       | Contenu                      |
| :-------------------------- | :--------------------------- |
| `gold_sales`                | Données de ventes            |
| `gold_sales_by_category`    | Ventes par catégorie         |
| `gold_sales_by_month`       | Ventes mensuelles            |
| `gold_sales_by_state`       | Ventes par État              |
| `gold_sales_by_payment`     | Ventes par moyen de paiement |
| `gold_reviews`              | Analyse des avis clients     |
| `gold_delivery_performance` | Performance des livraisons   |

## ⚙️ Modélisation analytique avec dbt

La branche dbt exploite les données Silver pour construire les modèles destinés à l'analyse.

Elle est organisée en trois niveaux :

* **Staging** : préparation des tables sources.
* **Intermediate** : enrichissement des données par jointures et transformations.
* **Marts** : création des tables finales destinées à l'analyse.

### Résultats dbt

| Niveau       | Nombre de modèles |
| :----------- | ----------------: |
| Staging      |                 9 |
| Intermediate |                 2 |
| Marts        |                 6 |
| **Total**    |            **17** |

**Qualité des données : 68 tests dbt réussis, sans erreur ni avertissement.**

Les tests contrôlent notamment l'unicité, la présence des valeurs obligatoires et l'intégrité des données.

## ⭐ Modèle analytique

Le modèle final comporte deux tables de faits et quatre dimensions.

### Tables de faits

| Modèle            | Description                                    |
| :---------------- | :--------------------------------------------- |
| `fct_orders`      | Informations et indicateurs au niveau commande |
| `fct_order_items` | Informations au niveau ligne de commande       |

### Tables de dimensions

| Modèle          | Description           |
| :-------------- | :-------------------- |
| `dim_customers` | Informations clients  |
| `dim_products`  | Informations produits |
| `dim_sellers`   | Informations vendeurs |
| `dim_date`      | Dimension calendrier  |

## 📊 Dashboard Power BI

Le tableau de bord Power BI exploite les six modèles dbt pour analyser les performances commerciales.

### Indicateurs clés

* Chiffre d'affaires.
* Nombre total de commandes.
* Panier moyen.
* Frais de livraison.
* Montant total des commandes.

### Analyses commerciales

* Évolution mensuelle du chiffre d'affaires.
* Chiffre d'affaires par catégorie de produits.
* Répartition des commandes par statut.
* Chiffre d'affaires par État.

Les indicateurs financiers sont exprimés en réal brésilien (R$).

## 📈 Résultats clés du projet

| Indicateur                  |         Résultat |
| :-------------------------- | ---------------: |
| Tables Bronze               |                9 |
| Tables Silver               |                9 |
| Tables Gold                 |                7 |
| Modèles dbt                 |               17 |
| Tests dbt réussis           |               68 |
| Commandes dans `fct_orders` |           99 441 |
| Lignes de commande          |          112 650 |
| Chiffre d'affaires produits | 13 591 643,70 R$ |
| Frais de livraison          |  2 251 909,54 R$ |
| Montant total des commandes | 15 843 553,24 R$ |

> **Note :** le chiffre d'affaires correspond au montant des produits. Le montant total des commandes inclut également les frais de livraison.

## 📂 Sources des données

Le projet utilise le jeu de données public **Brazilian E-Commerce Public Dataset by Olist**, disponible sur Kaggle.

Les données couvrent notamment :

* Les commandes.
* Les clients.
* Les produits.
* Les vendeurs.
* Les paiements.
* Les avis clients.
* Les informations de livraison.

## 🚀 Conclusion

Ce projet met en pratique les principales étapes d'un pipeline de Data Engineering, de l'ingestion des données jusqu'à leur exploitation analytique.

Il illustre l'utilisation combinée de **PySpark, Databricks, Delta Lake, SQL, dbt et Power BI** pour construire une plateforme de données structurée, contrôlée et orientée vers les besoins métiers.
