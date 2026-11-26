# ==========================================
# PROJET CYCLISTIC
# Analyse des comportements des utilisateurs
# ==========================================

message("Démarrage du projet Cyclistic...")

# 1. Chargement des bibliothèques
source("R/01_packages.R")

# 2. Importation annuelle
source("R/03_import_annuel.R")

# 3. Contrôle de la qualité des données
source("R/04_controle_qualite.R")

# 4. Nettoyage des données
source("R/05_nettoyage.R")

# 5. Analyse statistique
source("R/06_analyse.R")

# 6. Visualisation des résultats
source("R/07_visualisations.R")

# 7. Génération du rapport Quarto
source("R/08_rapport.R")

message("Projet Cyclistic : exécution terminée.")