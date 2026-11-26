# ==================================================
# CONTRÔLE QUALITÉ DES DONNÉES - CYCLISTIC 2025
# ==================================================

# Chargement des bibliothèques
source("R/01_packages.R")


# 1. CHARGEMENT DE LA BASE ANNUELLE ----------------

cyclistic_2025_brut <- readRDS(
  "data/processed/cyclistic_2025_brut.rds"
)

# Vérification de la structure
glimpse(cyclistic_2025_brut)

# Nombre total de trajets
nrow(cyclistic_2025_brut)


# 2. PRÉPARATION DES VARIABLES ---------------------

# Conversion des dates et création des variables
cyclistic_2025_prepare <- cyclistic_2025_brut %>%
  mutate(
    started_at = ymd_hms(
      started_at,
      tz = "America/Chicago"
    ),
    
    ended_at = ymd_hms(
      ended_at,
      tz = "America/Chicago"
    ),
    
    ride_length = as.numeric(
      difftime(
        ended_at,
        started_at,
        units = "mins"
      )
    ),
    
    day_of_week = wday(
      started_at,
      label = TRUE,
      week_start = 1
    ),
    
    month = month(started_at),
    
    hour = hour(started_at)
  )


# 3. VÉRIFICATION DES DATES ------------------------

# Répartition des trajets par année et par mois
cyclistic_2025_prepare %>%
  count(
    annee = year(started_at),
    mois = month(started_at)
  ) %>%
  arrange(annee, mois)

# Vérification des dates extrêmes
cyclistic_2025_prepare %>%
  summarise(
    premiere_date = min(started_at, na.rm = TRUE),
    derniere_date = max(started_at, na.rm = TRUE)
  )

# Vérification du fuseau horaire
class(cyclistic_2025_prepare$started_at)
tz(cyclistic_2025_prepare$started_at)


# 4. EXAMEN DES TRAJETS HORS PÉRIODE ---------------

# Identifier les trajets dont la date de début
# est antérieure à 2025

trajets_2024 <- cyclistic_2025_prepare %>%
  filter(
    year(started_at) == 2024
  )

# Nombre de trajets concernés
nrow(trajets_2024)

# Examiner les premières observations
trajets_2024 %>%
  select(
    ride_id,
    started_at,
    ended_at,
    member_casual,
    source_index
  ) %>%
  print(n = 15)

# INTERPRÉTATION
# Lors de notre première exploration, nous avons
# identifié 53 trajets datés de décembre 2024.
#
# Plusieurs explications sont possibles :
# - Certains trajets peuvent chevaucher deux années.
# - Le fuseau horaire peut modifier l'interprétation
#   des dates proches de minuit.
# - Les fichiers mensuels peuvent contenir des
#   observations hors de leur période nominale.
#
# Ces observations doivent être vérifiées avant
# d'appliquer le filtre final de l'année 2025.


# 5. DIAGNOSTIC GLOBAL DE QUALITÉ ------------------

diagnostic <- cyclistic_2025_prepare %>%
  summarise(
    total_trajets = n(),
    
    ride_id_manquants = sum(
      is.na(ride_id)
    ),
    
    doublons_ride_id = sum(
      duplicated(ride_id) & !is.na(ride_id)
    ),
    
    categories_manquantes = sum(
      is.na(member_casual)
    ),
    
    dates_manquantes = sum(
      is.na(started_at) | is.na(ended_at)
    ),
    
    durees_negatives = sum(
      ride_length < 0,
      na.rm = TRUE
    ),
    
    durees_nulles = sum(
      ride_length == 0,
      na.rm = TRUE
    ),
    
    durees_plus_24h = sum(
      ride_length > 1440,
      na.rm = TRUE
    ),
    
    trajets_hors_2025 = sum(
      !is.na(started_at) &
        (
          started_at < ymd_hms(
            "2025-01-01 00:00:00",
            tz = "America/Chicago"
          ) |
            started_at >= ymd_hms(
              "2026-01-01 00:00:00",
              tz = "America/Chicago"
            )
        )
    )
  )

# Affichage du tableau diagnostic
print(diagnostic, width = Inf)


# 6. PREMIÈRE INTERPRÉTATION -----------------------

# Le diagnostic met en évidence plusieurs anomalies :
#
# A. Les trajets hors période
# Les trajets commencés en dehors de 2025 ne
# correspondent pas à notre période d'analyse.
#
# B. Les durées négatives
# Elles nécessitent une investigation supplémentaire.
# Elles peuvent notamment être liées à une anomalie
# d'enregistrement ou à un changement d'heure.
#
# C. Les durées supérieures à 24 heures
# Ces observations peuvent correspondre à des
# trajets atypiques ou à des problèmes d'enregistrement.
#
# Nous ne devons pas les supprimer automatiquement.
# Nous étudierons leur influence sur les indicateurs
# statistiques avant de prendre une décision.


# 7. SAUVEGARDE DE LA BASE PRÉPARÉE ----------------

saveRDS(
  cyclistic_2025_prepare,
  "data/processed/cyclistic_2025_prepare.rds"
)