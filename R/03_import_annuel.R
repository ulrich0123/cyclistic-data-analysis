# ==================================================
# IMPORTATION DES DONNÉES ANNUELLES - CYCLISTIC 2025
# ==================================================

# Chargement des bibliothèques
source("R/01_packages.R")


# 1. IDENTIFIER LES FICHIERS CSV DE 2025 -----------

fichiers <- list.files(
  path = "data/raw",
  pattern = "^2025(0[1-9]|1[0-2])-divvy-tripdata\\.csv$",
  full.names = TRUE
)


# 2. VÉRIFIER LES FICHIERS DÉTECTÉS ----------------

length(fichiers)
basename(fichiers)

# Vérifier que les 12 fichiers sont présents
stopifnot(length(fichiers) == 12)


# 3. IMPORTER ET RÉUNIR LES DONNÉES ----------------

cyclistic_2025_brut <- fichiers %>%
  map_dfr(
    ~ read_csv(
      .x,
      col_types = cols(
        .default = col_guess(),
        started_at = col_character(),
        ended_at = col_character()
      ),
      show_col_types = FALSE
    ),
    .id = "source_index"
  )


# 4. VÉRIFIER LE RÉSULTAT --------------------------

# Structure des données
glimpse(cyclistic_2025_brut)

# Nombre de lignes
nrow(cyclistic_2025_brut)

# Dimensions
dim(cyclistic_2025_brut)


# 5. SAUVEGARDER LA BASE BRUTE ---------------------

saveRDS(
  cyclistic_2025_brut,
  "data/processed/cyclistic_2025_brut.rds"
)