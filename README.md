\# E-Commerce Data Platform



\## Présentation du projet



\*\*E-Commerce Data Platform\*\* est un projet de Data Engineering réalisé à partir du jeu de données public Olist, qui contient des données relatives aux commandes, aux clients, aux produits, aux vendeurs et aux paiements d'une plateforme e-commerce brésilienne.



L'objectif est de concevoir une plateforme de données permettant de collecter, nettoyer, transformer, tester et analyser les données, jusqu'à leur exploitation dans un tableau de bord Power BI.



Ce projet met en œuvre une architecture de données inspirée du modèle \*\*Medallion (Bronze, Silver, Gold)\*\*, avec des transformations PySpark et dbt.



\## Architecture du projet



```text

&#x20;                DONNÉES SOURCES OLIST

&#x20;                      9 fichiers CSV

&#x20;                           |

&#x20;                           v

&#x20;                      DATABRICKS

&#x20;                           |

&#x20;                           v

&#x20;                    BRONZE - DELTA

&#x20;                    9 tables brutes

&#x20;                           |

&#x20;                           v

&#x20;                   SILVER - PYSPARK

&#x20;                 9 tables nettoyées

&#x20;                           |

&#x20;                +----------+----------+

&#x20;                |                     |

&#x20;                v                     v

&#x20;          GOLD - PYSPARK           dbt CORE

&#x20;           7 tables             9 modèles staging

&#x20;        d'agrégation            2 intermédiaires

&#x20;                                     |

&#x20;                                     v

&#x20;                                 6 MARTS

&#x20;                                     |

&#x20;                                     v

&#x20;                                 POWER BI

&#x20;                              Tableau de bord

```



Les couches Gold et dbt sont deux branches distinctes construites à partir des tables Silver.



Les tables Gold sont produites avec PySpark. Les modèles dbt utilisent directement les tables Silver comme sources. Le tableau de bord Power BI exploite les six modèles finaux produits par dbt.



\## Technologies utilisées



| Technologie    | Utilisation                             |

| -------------- | --------------------------------------- |

| Python         | Langage de programmation                |

| PySpark        | Ingestion et transformation des données |

| Databricks     | Plateforme de traitement des données    |

| Delta Lake     | Stockage des tables                     |

| Unity Catalog  | Organisation et gestion des données     |

| SQL            | Requêtes et transformations             |

| dbt Core       | Modélisation et tests des données       |

| dbt-databricks | Connexion entre dbt et Databricks       |

| Power BI       | Visualisation et analyse                |

| Git / GitHub   | Gestion du code source                  |



\## Pipeline de données



\### 1. Bronze – Ingestion



Les neuf fichiers CSV du dataset Olist sont chargés dans Databricks et enregistrés sous forme de tables Delta.



Cette couche conserve les données brutes pour constituer la première étape du pipeline.



\*\*Résultat : 9 tables Bronze.\*\*



\### 2. Silver – Nettoyage et qualité



Les données sont nettoyées et préparées avec PySpark.



Principales opérations réalisées :



\* Normalisation des chaînes de caractères.

\* Harmonisation des formats de dates et timestamps.

\* Conversion des types numériques.

\* Nettoyage des identifiants.

\* Suppression des doublons exacts dans les données géographiques.

\* Vérification des clés et de la cohérence des données.

\* Conservation des valeurs NULL lorsqu'elles représentent une information manquante pertinente.



Exemple : les dates de livraison absentes sont conservées lorsqu'une commande n'a pas encore été livrée.



Pour la table géographique, 261 831 doublons exacts ont été éliminés, permettant de passer de 1 000 163 à 738 332 lignes.



\*\*Résultat : 9 tables Silver nettoyées.\*\*



\### 3. Gold – Agrégations analytiques avec PySpark



Les données Silver sont exploitées pour construire sept tables analytiques :



| Table                     | Description                               |

| ------------------------- | ----------------------------------------- |

| gold\_sales                | Indicateurs de ventes par commande        |

| gold\_sales\_by\_category    | Ventes par catégorie de produits          |

| gold\_sales\_by\_month       | Évolution mensuelle des ventes            |

| gold\_sales\_by\_state       | Ventes par État                           |

| gold\_sales\_by\_payment     | Répartition par moyen de paiement         |

| gold\_reviews              | Répartition des notes clients             |

| gold\_delivery\_performance | Indicateurs de performance des livraisons |



\*\*Résultat : 7 tables Gold.\*\*



\### 4. Modélisation analytique avec dbt



dbt Core est utilisé pour construire une couche de modélisation analytique directement à partir des tables Silver.



Le projet dbt est organisé en trois niveaux :



\*\*Staging – 9 modèles\*\*



Préparation et sélection des données sources.



\*\*Intermediate – 2 modèles\*\*



Enrichissement des commandes et des lignes de commande grâce aux jointures entre les différentes tables.



\*\*Marts – 6 modèles\*\*



| Modèle          | Description                             |

| --------------- | --------------------------------------- |

| fct\_orders      | Indicateurs au niveau commande          |

| fct\_order\_items | Indicateurs au niveau ligne de commande |

| dim\_customers   | Dimension clients                       |

| dim\_products    | Dimension produits                      |

| dim\_sellers     | Dimension vendeurs                      |

| dim\_date        | Dimension calendrier                    |



Les modèles finaux sont matérialisés sous forme de tables dans Databricks et exploités par Power BI.



\*\*Résultat : 17 modèles dbt.\*\*



\### 5. Tests et qualité des données avec dbt



Des tests automatisés sont utilisés pour contrôler la qualité des modèles.



Contrôles réalisés :



\* Unicité des identifiants.

\* Absence de valeurs NULL sur les champs obligatoires.

\* Vérification des clés composites.

\* Contrôle de la structure des modèles.

\* Vérification de l'intégrité des données transformées.



Un test personnalisé vérifie notamment l'unicité de la combinaison `order\_id` et `order\_item\_id` dans la table des lignes de commande.



\*\*Résultat de l'exécution complète :\*\*



\* 68 tests réussis.

\* 0 avertissement.

\* 0 erreur.



\## Tableau de bord Power BI



Un tableau de bord Power BI a été réalisé à partir des six modèles dbt.



Il comporte deux pages :



\### Vue globale



Présentation des principaux indicateurs :



\* Chiffre d'affaires.

\* Nombre total de commandes.

\* Panier moyen.

\* Frais de livraison.

\* Montant total des commandes.



\### Analyse des ventes



Visualisations permettant d'explorer :



\* L'évolution mensuelle du chiffre d'affaires.

\* Le chiffre d'affaires par catégorie de produits.

\* La répartition des commandes par statut.

\* Le chiffre d'affaires par État.



Un filtre par année permet de consulter les données selon la période sélectionnée.



\## Résultats du projet



Le pipeline permet d'exploiter les données Olist et de produire les indicateurs suivants :



| Indicateur                         |         Résultat |

| ---------------------------------- | ---------------: |

| Commandes dans fct\_orders          |           99 441 |

| Lignes de commande                 |          112 650 |

| Clients uniques                    |           96 096 |

| Produits                           |           32 951 |

| Vendeurs                           |            3 095 |

| Jours dans la dimension calendrier |              760 |

| Chiffre d'affaires produits        | 13 591 643,70 R$ |

| Frais de livraison                 |  2 251 909,54 R$ |

| Montant total avec livraison       | 15 843 553,24 R$ |

| Panier moyen, livraison incluse    |        159,30 R$ |



Le chiffre d'affaires correspond ici à la somme des prix des produits. Le montant total inclut également les frais de livraison.



\## Structure du dépôt



```text

ecommerce-data-platform/

│

├── dbt\_ecommerce/

│   ├── analyses/

│   ├── macros/

│   ├── models/

│   │   ├── staging/

│   │   ├── intermediate/

│   │   └── marts/

│   ├── seeds/

│   ├── snapshots/

│   ├── tests/

│   │   └── unique\_order\_items.sql

│   ├── dbt\_project.yml

│   └── README.md

│

└── README.md

```



Les dossiers générés automatiquement par dbt (`target` et `logs`) ainsi que l'environnement virtuel Python (`.venv`) ne sont pas inclus dans cette présentation.



\## Installation et exécution de dbt



\### Prérequis



\* Python 3.11

\* Databricks avec accès aux tables Silver

\* Un SQL Warehouse Databricks

\* dbt Core 1.12.8

\* dbt-databricks 1.13.2



\### Création de l'environnement Python



Depuis la racine du projet :



```powershell

python -m venv .venv

.\\.venv\\Scripts\\Activate.ps1

```



Installation des dépendances :



```powershell

pip install dbt-core==1.12.8 dbt-databricks==1.13.2

```



\### Configuration Databricks



Configurer le profil dbt dans :



```text

\~/.dbt/profiles.yml

```



Le profil doit contenir les informations de connexion Databricks : catalogue, schéma, hostname, HTTP path et jeton d'accès.



Le jeton doit être fourni via une variable d'environnement `DATABRICKS\_TOKEN`. Il ne doit jamais être publié dans le dépôt GitHub.



\### Exécution



Se placer dans le dossier dbt :



```powershell

cd dbt\_ecommerce

```



Vérifier la connexion :



```powershell

dbt debug

```



Exécuter les modèles :



```powershell

dbt run

```



Lancer les tests :



```powershell

dbt test

```



\## Limites et perspectives d'amélioration



Ce projet constitue une réalisation de portfolio sur un jeu de données public et statique.



Des évolutions possibles :



\* Automatiser l'exécution du pipeline avec Airflow.

\* Mettre en place une intégration continue avec GitHub Actions.

\* Ajouter une ingestion incrémentale des nouvelles données.

\* Renforcer le monitoring et le suivi de la qualité des données.

\* Ajouter des indicateurs analytiques supplémentaires.



\## Source des données



Dataset utilisé : \*\*Brazilian E-Commerce Public Dataset by Olist\*\*.



Source : Kaggle.



Projet réalisé dans le cadre de la mise en pratique de compétences en Data Engineering, traitement de données, modélisation analytique et Business Intelligence.



