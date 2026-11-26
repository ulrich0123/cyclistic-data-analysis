# ==================================================
# NETTOYAGE DES DONNÉES - CYCLISTIC 2025
# ==================================================

# Chargement des bibliothèques
source("R/01_packages.R")


# 1. CHARGEMENT DE LA BASE PRÉPARÉE ----------------

cyclistic_2025_prepare <- readRDS(
  "data/processed/cyclistic_2025_prepare.rds"
)

# Vérification
glimpse(cyclistic_2025_prepare)
nrow(cyclistic_2025_prepare)


# 2. EXAMEN DES TRAJETS ATYPIQUES ------------------

# Trajets de plus de 24 heures
cyclistic_2025_prepare %>%
  filter(ride_length > 1440) %>%
  group_by(member_casual) %>%
  summarise(
    nombre_trajets = n(),
    duree_mediane = median(ride_length),
    duree_maximale = max(ride_length),
    .groups = "drop"
  )

# INTERPRÉTATION
# Dans notre analyse initiale, les trajets de plus
# de 24 heures étaient davantage présents chez
# les utilisateurs occasionnels.
#
# Ces trajets peuvent correspondre à une utilisation
# prolongée ou à des anomalies d'enregistrement.
#
# Nous les conservons provisoirement.


# 3. EXAMEN DES DURÉES NÉGATIVES -------------------

cyclistic_2025_prepare %>%
  filter(ride_length < 0) %>%
  select(
    ride_id,
    started_at,
    ended_at,
    ride_length,
    member_casual
  ) %>%
  print(n = Inf)

# INTERPRÉTATION
# Lors de notre première analyse, nous avions
# identifié 29 durées négatives.
#
# Ces trajets commençaient le 2 novembre 2025,
# entre environ 1 h et 2 h du matin.
#
# Cette date correspond au passage de l'heure
# d'été à l'heure d'hiver à Chicago.
#
# Les horloges ont reculé d'une heure.
#
# Ces durées négatives pourraient donc être liées
# au changement d'heure plutôt qu'à des erreurs
# d'enregistrement.
#
# Nous choisissons de les exclure de notre analyse
# des durées, car leur durée réelle reste incertaine.


# 4. CONSTRUCTION DE LA BASE NETTOYÉE --------------

cyclistic_2025_clean <- cyclistic_2025_prepare %>%
  filter(
    started_at >= ymd_hms(
      "2025-01-01 00:00:00",
      tz = "America/Chicago"
    ),
    
    started_at < ymd_hms(
      "2026-01-01 00:00:00",
      tz = "America/Chicago"
    ),
    
    !is.na(ride_length),
    
    ride_length > 0
  )

# Nombre de trajets conservés
nrow(cyclistic_2025_clean)

# Nombre de trajets exclus
nrow(cyclistic_2025_prepare) -
  nrow(cyclistic_2025_clean)


# 5. STATISTIQUES APRÈS NETTOYAGE ------------------

cyclistic_2025_clean %>%
  summarise(
    duree_min = min(ride_length),
    duree_max = max(ride_length),
    duree_moyenne = mean(ride_length),
    duree_mediane = median(ride_length)
  )


# 6. INFLUENCE DES TRAJETS EXTRÊMES ----------------

# Comparaison des durées moyennes avec et sans
# les trajets supérieurs à 24 heures

comparaison <- cyclistic_2025_clean %>%
  group_by(member_casual) %>%
  summarise(
    moyenne_complete = mean(ride_length),
    
    moyenne_sans_24h = mean(
      ride_length[ride_length <= 1440]
    ),
    
    mediane_complete = median(ride_length),
    
    .groups = "drop"
  )

print(comparaison)

# INTERPRÉTATION
# Dans notre analyse initiale, les trajets longs
# augmentaient davantage la moyenne des
# utilisateurs occasionnels.
#
# Chez les occasionnels :
# environ 19,1 minutes sans les trajets de plus
# de 24 heures, contre 22,6 minutes avec.
#
# Chez les membres annuels :
# environ 12,0 minutes sans ces trajets,
# contre 12,3 minutes avec.
#
# Les trajets extrêmes influencent donc davantage
# la moyenne des utilisateurs occasionnels.
#
# Nous conserverons ces trajets dans la base
# principale et présenterons les résultats
# avec et sans les durées supérieures à 24 heures.


# 7. EXAMEN DES DURÉES PROCHES DE 1500 MINUTES -----

# Fréquence des durées arrondies
cyclistic_2025_prepare %>%
  filter(ride_length > 1440) %>%
  mutate(
    duree_arrondie = round(ride_length)
  ) %>%
  count(duree_arrondie, sort = TRUE) %>%
  head(15)

# Vérification de la concentration autour de 1500 min
cyclistic_2025_prepare %>%
  summarise(
    exactement_1500 = sum(
      ride_length == 1500,
      na.rm = TRUE
    ),
    
    entre_1499_et_1501 = sum(
      between(ride_length, 1499, 1501),
      na.rm = TRUE
    )
  )

# INTERPRÉTATION
# Notre analyse initiale avait révélé une
# concentration inhabituelle de trajets autour
# de 1500 minutes.
#
# Cela pourrait suggérer un plafonnement technique
# ou un mécanisme automatique de clôture des trajets.
#
# Cependant, nous ne disposons pas de documentation
# permettant de confirmer cette hypothèse.
#
# Nous conservons donc ces observations, tout en
# signalant leur caractère atypique.


# 8. SAUVEGARDE DE LA BASE NETTOYÉE ----------------

saveRDS(
  cyclistic_2025_clean,
  "data/processed/cyclistic_2025_clean.rds"
)