# ==================================================
# EXPLORATION DES DONNÉES DE JANVIER 2025
# ==================================================

# Chargement des bibliothèques
source("R/01_packages.R")


# 1. IMPORTATION DES DONNÉES -----------------------

cyclistic <- read.csv(
  "data/raw/202501-divvy-tripdata.csv",
  header = TRUE
)

# Premières observations
head(cyclistic)

# Dimensions
dim(cyclistic)

# Noms des variables
names(cyclistic)


# 2. PREMIÈRE EXPLORATION STATISTIQUE --------------

# Nombre de trajets par catégorie
table(cyclistic$member_casual)

# Proportion de trajets par catégorie
prop.table(table(cyclistic$member_casual)) * 100


# 3. QUALITÉ DES DONNÉES ---------------------------

# Structure des données
glimpse(cyclistic)
summary(cyclistic)

# Valeurs manquantes
colSums(is.na(cyclistic))

# Tableau diagnostic des valeurs manquantes
diagnostic_na <- data.frame(
  variable = names(cyclistic),
  nombre_na = colSums(is.na(cyclistic)),
  pourcentage_na = round(
    colMeans(is.na(cyclistic)) * 100, 2
  )
)

print(diagnostic_na)

# Recherche des identifiants dupliqués
sum(duplicated(cyclistic$ride_id))

# Catégories d'utilisateurs
unique(cyclistic$member_casual)


# 4. PRÉPARATION DES VARIABLES TEMPORELLES ---------

# Vérifier le format des dates
class(cyclistic$started_at)
class(cyclistic$ended_at)

# Conversion des dates
cyclistic <- cyclistic %>%
  mutate(
    started_at = ymd_hms(started_at, tz = "America/Chicago"),
    ended_at = ymd_hms(ended_at, tz = "America/Chicago")
  )

# Calcul de la durée des trajets (minutes)
cyclistic <- cyclistic %>%
  mutate(
    ride_length = as.numeric(
      difftime(ended_at, started_at, units = "mins")
    )
  )

# Création du jour de la semaine
cyclistic <- cyclistic %>%
  mutate(
    day_of_week = wday(
      started_at,
      label = TRUE,
      week_start = 1
    )
  )

# Extraction du mois et de l'heure
cyclistic <- cyclistic %>%
  mutate(
    month = month(started_at),
    hour = hour(started_at)
  )


# 5. STATISTIQUES DESCRIPTIVES DES DURÉES ----------

# Durée moyenne, médiane et autres indicateurs
# selon le type d'utilisateur

stat_durees <- cyclistic %>%
  group_by(member_casual) %>%
  summarise(
    n = sum(!is.na(ride_length)),
    moyenne = mean(ride_length, na.rm = TRUE),
    mediane = median(ride_length, na.rm = TRUE),
    ecart_type = sd(ride_length, na.rm = TRUE),
    q1 = quantile(ride_length, 0.25, na.rm = TRUE),
    q3 = quantile(ride_length, 0.75, na.rm = TRUE),
    maximum = max(ride_length, na.rm = TRUE),
    .groups = "drop"
  )

print(stat_durees)

# INTERPRÉTATION
# Les utilisateurs occasionnels présentent des durées
# moyennes et médianes supérieures à celles des membres annuels.
#
# Cette différence pourrait suggérer une utilisation davantage
# orientée vers les loisirs, tandis que les abonnés pourraient
# privilégier des déplacements réguliers et plus courts.
#
# Toutefois, des analyses complémentaires des horaires,
# des jours et des itinéraires sont nécessaires.
#
# Attention : cette conclusion concerne uniquement janvier.


# 6. ANALYSE DES JOURS DE LA SEMAINE ---------------

# Nombre de trajets par jour et par catégorie

trajets_jour <- cyclistic %>%
  group_by(member_casual, day_of_week) %>%
  summarise(
    nombre_trajets = n(),
    .groups = "drop"
  )

# Calcul des proportions

trajets_jour <- trajets_jour %>%
  group_by(member_casual) %>%
  mutate(
    proportion = nombre_trajets / sum(nombre_trajets) * 100
  ) %>%
  ungroup()

print(trajets_jour)

# INTERPRÉTATION
# Les utilisateurs occasionnels effectuent proportionnellement
# davantage de trajets le week-end que les membres annuels.
#
# Le samedi et le dimanche concentrent 24,53 % des trajets
# occasionnels contre 18,91 % chez les membres annuels.
#
# Soit un écart de 5,62 points de pourcentage.
#
# Cela pourrait refléter un usage davantage orienté
# vers les loisirs chez les utilisateurs occasionnels.
#
# Les membres annuels présentent une activité plus soutenue
# en début de semaine, compatible avec des déplacements réguliers.