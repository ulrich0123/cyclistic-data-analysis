
# ==================================================
# ANALYSE STATISTIQUE - CYCLISTIC 2025
# ==================================================

# Chargement des bibliothèques
source("R/01_packages.R")

# Chargement de la base nettoyée
cyclistic_2025_clean <- readRDS(
  "data/processed/cyclistic_2025_clean.rds"
)

# 1. Répartition globale des trajets ------------

repartition_globale <- cyclistic_2025_clean %>%
  count(member_casual, name = "nombre_trajets") %>%
  mutate(
    proportion = 100 * nombre_trajets /
      sum(nombre_trajets)
  )

# 2. RÉPARTITION PAR JOUR DE LA SEMAINE ------------

trajets_jour_2025 <- cyclistic_2025_clean %>%
  count(
    member_casual,
    day_of_week,
    name = "nombre_trajets"
  ) %>%
  group_by(member_casual) %>%
  mutate(
    proportion = 100 * nombre_trajets /
      sum(nombre_trajets)
  ) %>%
  ungroup()

print(trajets_jour_2025)

# INTERPRÉTATION
# Les membres annuels concentrent davantage leurs
# trajets pendant les jours ouvrés.
#
# Les utilisateurs occasionnels présentent une
# proportion plus importante de trajets le week-end.
#
# Cela suggère des comportements d'utilisation
# différents entre les deux catégories.


# 3. COMPARAISON SEMAINE / WEEK-END ----------------

comparaison_weekend <- cyclistic_2025_clean %>%
  mutate(
    periode = if_else(
      wday(started_at, week_start = 1) >= 6,
      "Weekend",
      "Weekday"
    )
  ) %>%
  count(
    member_casual,
    periode,
    name = "nombre_trajets"
  ) %>%
  group_by(member_casual) %>%
  mutate(
    proportion = round(
      100 * nombre_trajets / sum(nombre_trajets),
      2
    )
  ) %>%
  ungroup()

print(comparaison_weekend)

# INTERPRÉTATION
# Dans notre analyse initiale :
#
# Les membres annuels réalisaient environ 76,6 %
# de leurs trajets en semaine et 23,4 % le week-end.
#
# Les utilisateurs occasionnels réalisaient environ
# 62,7 % de leurs trajets en semaine et 37,3 %
# le week-end.
#
# Ces différences sont compatibles avec une
# utilisation plus régulière chez les membres
# et davantage récréative chez les occasionnels.
#
# Attention : les motifs des déplacements ne sont
# pas directement observés dans les données.

# 4.Analyse des durées -----------

durees_trajets <- cyclistic_2025_clean %>%
  group_by(member_casual) %>%
  summarise(
    duree_moyenne = mean(ride_length),
    duree_mediane = median(ride_length),
    .groups = "drop"
  )

# 5. ANALYSE DES HORAIRES DE DÉPLACEMENT -----------

trajets_heure <- cyclistic_2025_clean %>%
  count(
    member_casual,
    hour,
    name = "nombre_trajets"
  ) %>%
  group_by(member_casual) %>%
  mutate(
    proportion = 100 * nombre_trajets /
      sum(nombre_trajets)
  ) %>%
  ungroup()

print(trajets_heure)

# INTERPRÉTATION
# Les membres annuels présentent deux pics
# de fréquentation :
# - Vers 8 h du matin
# - Vers 17 h
#
# Ces horaires correspondent approximativement
# aux périodes habituelles de déplacement
# domicile-travail.
#
# Les utilisateurs occasionnels présentent
# une activité davantage répartie dans la journée,
# avec une fréquentation importante l'après-midi.
#
# Ces observations renforcent l'hypothèse de
# comportements différents entre les deux groupes.


# 6. HORAIRES EN SEMAINE ET LE WEEK-END ------------

trajets_heure_periode <- cyclistic_2025_clean %>%
  mutate(
    periode = if_else(
      wday(started_at, week_start = 1) >= 6,
      "Weekend",
      "Weekday"
    )
  ) %>%
  count(
    member_casual,
    periode,
    hour,
    name = "nombre_trajets"
  ) %>%
  group_by(member_casual, periode) %>%
  mutate(
    proportion = 100 * nombre_trajets /
      sum(nombre_trajets)
  ) %>%
  ungroup()

print(trajets_heure_periode)

# INTERPRÉTATION
# Cette analyse permet de comparer les horaires
# d'utilisation selon la catégorie de cycliste
# et selon la période de la semaine.
#
# Nous cherchons notamment à vérifier si les pics
# matinaux et de fin de journée sont plus marqués
# pendant les jours ouvrés.


# 7. ANALYSE DE LA SAISONNALITÉ --------------------

trajets_mois <- cyclistic_2025_clean %>%
  count(
    member_casual,
    month,
    name = "nombre_trajets"
  ) %>%
  group_by(member_casual) %>%
  mutate(
    proportion = 100 * nombre_trajets /
      sum(nombre_trajets)
  ) %>%
  ungroup()

print(trajets_mois)

# INTERPRÉTATION
# Dans notre analyse initiale, environ 61 % des
# trajets occasionnels étaient concentrés entre
# juin et septembre 2025.
#
# Les utilisateurs occasionnels présentent donc
# une forte saisonnalité.
#
# Les membres annuels présentent également une
# augmentation pendant les mois chauds, mais leur
# utilisation est davantage répartie sur l'année.
#
# Cela suggère que la période estivale pourrait
# représenter une opportunité intéressante pour
# promouvoir les abonnements annuels.
#
# Cette conclusion devra être confirmée par les
# résultats recalculés.


# 8. ANALYSE DES TYPES DE VÉLOS --------------------

types_velos <- cyclistic_2025_clean %>%
  count(
    member_casual,
    rideable_type,
    name = "nombre_trajets"
  ) %>%
  group_by(member_casual) %>%
  mutate(
    proportion = round(
      100 * nombre_trajets / sum(nombre_trajets),
      2
    )
  ) %>%
  ungroup()

print(types_velos)

# INTERPRÉTATION
# Le type de vélo utilisé ne semble pas constituer
# une différence comportementale majeure entre
# les membres et les utilisateurs occasionnels.
#
# Il serait donc difficile de justifier une campagne
# de conversion uniquement à partir de cette variable.
#
# L'utilisation des vélos électriques pourrait
# néanmoins présenter un intérêt commercial.


# 9. SAUVEGARDE DES RÉSULTATS ----------------------

saveRDS(
  list(
    repartition_globale = repartition_globale,
    trajets_jour_2025 = trajets_jour_2025,
    comparaison_weekend = comparaison_weekend,
    trajets_heure = trajets_heure,
    trajets_heure_periode = trajets_heure_periode,
    trajets_mois = trajets_mois,
    types_velos = types_velos,
    durees_trajets = durees_trajets
  ),
  "data/processed/resultats_analyse.rds"
)
