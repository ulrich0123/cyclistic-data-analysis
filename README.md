
# Cyclistic — Analyse des comportements des utilisateurs

![R](https://img.shields.io/badge/Language-R-276DC3)
![Quarto](https://img.shields.io/badge/Reporting-Quarto-39729E)
![Data](https://img.shields.io/badge/Trajets-5.55M-success)
![Year](https://img.shields.io/badge/Année-2025-lightgrey)

[Consulter le rapport interactif complet]( https://ulrich0123.github.io/cyclistic-data-analysis/)

## Présentation du projet

Ce projet d'analyse de données a été réalisé dans le cadre
de l'étude de cas finale du programme Google Data Analytics.

Il vise à analyser les différences de comportement entre
les membres annuels et les utilisateurs occasionnels
d'un service de vélos partagés à Chicago.

## Problématique métier

Comment exploiter les différences de comportement entre
les utilisateurs occasionnels et les membres annuels
afin de favoriser la souscription d'abonnements annuels ?

## Chiffres clés

| Indicateur | Valeur |
|---|---:|
| Période étudiée | Année 2025 |
| Observations initiales | 5 552 994 |
| Trajets analysés | 5 552 912 |
| Fichiers sources | 12 |
| Observations exclues | 82 |

## Technologies utilisées

- R
- RStudio
- tidyverse
- dplyr
- lubridate
- ggplot2
- Quarto
- Markdown

## Méthodologie

Le projet suit les six étapes du processus
Google Data Analytics :

1. ASK — Définition de la problématique
2. PREPARE — Collecte des données
3. PROCESS — Nettoyage et préparation
4. ANALYZE — Analyse statistique
5. SHARE — Visualisation et communication
6. ACT — Recommandations stratégiques

## Principaux résultats

- Les membres annuels représentent environ 64 %
  des trajets enregistrés.

- La durée médiane des trajets occasionnels est
  supérieure d'environ 33 % à celle des membres.

- 37,3 % des trajets occasionnels sont réalisés
  le week-end, contre 23,4 % chez les membres.

- Les membres présentent deux pics de fréquentation,
  vers 8 h et 17 h.

- Environ 61 % des trajets occasionnels sont
  concentrés entre juin et septembre.

- Les vélos électriques représentent environ
  deux tiers des trajets dans les deux catégories.

## Visualisations

### Répartition hebdomadaire

![Répartition hebdomadaire](figures/repartition_jours.png)

### Profils horaires

![Profils horaires](figures/horaires.png)

### Saisonnalité

![Saisonnalité](figures/saisonnalite.png)

## Recommandations marketing

1. Intensifier les campagnes pendant la période estivale.
2. Adapter les campagnes aux usages du week-end.
3. Valoriser les avantages économiques et pratiques
   de l'abonnement annuel.

Ces recommandations devront être évaluées au moyen
d'expérimentations contrôlées.

## Organisation du projet

- `R/` : scripts de traitement et d'analyse.
- `data/` : données brutes et données traitées.
- `figures/` : visualisations statistiques.
- `reports/` : rapport d'analyse Quarto.
- `main.R` : script principal d'exécution.


## Reproduction de l'analyse

### Prérequis

- R
- RStudio (facultatif)
- Quarto
- Git (pour cloner le dépôt)

### Préparation des données

Télécharger les douze fichiers CSV de l'année 2025
depuis la plateforme Divvy.

Placer les fichiers CSV décompressés dans le dossier
`data/raw/`.

Les données brutes ne sont pas incluses dans le dépôt
en raison de leur volume.

### Installation des dépendances

Ouvrir le projet RStudio ou démarrer une session R
à la racine du projet.

```r
install.packages("renv")
renv::restore()
```

### Exécution du projet

```r
source("main.R")
```

Le script principal automatise les étapes suivantes :

1. Chargement des bibliothèques.
2. Importation des données.
3. Contrôle de la qualité.
4. Nettoyage des observations.
5. Analyse statistique.
6. Génération des visualisations.
7. Production du rapport Quarto.

### Résultats générés

Les visualisations sont enregistrées dans le dossier
`figures/`.

Le rapport final est disponible à l'emplacement :

`reports/rapport_cyclistic.html`

## Rapport complet

[Consulter le rapport d'analyse](reports/rapport_cyclistic.html)

## Source des données

Les données proviennent du service Divvy de Chicago :

https://divvy-tripdata.s3.amazonaws.com/index.html

## Limites de l'étude

Les données décrivent les trajets et non les clients
uniques. Les résultats sont descriptifs et ne permettent
pas d'établir des relations de causalité ni de mesurer
directement les conversions vers l'abonnement annuel.

## Auteur

Kouakou Kouaobilé Ulrich Corneil 

Étudiant à l'Institut de Science Financière
et d'Assurances (ISFA).

Intérêts : actuariat, statistiques, finance
et analyse de données.
