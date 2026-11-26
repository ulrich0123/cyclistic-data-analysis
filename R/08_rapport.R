# ==========================================
# 08 - Génération du rapport Quarto
# ==========================================

message("Génération du rapport Quarto...")

quarto::quarto_render(
  input = "reports/rapport_cyclistic.qmd",
  output_format = "html"
)

message("Rapport Quarto généré avec succès.")


# Préparation du rapport pour GitHub Pages

dir.create(
  "docs",
  showWarnings = FALSE
)

copie_reussie <- file.copy(
  from = "reports/rapport_cyclistic.html",
  to = "docs/index.html",
  overwrite = TRUE
)

stopifnot(copie_reussie)

# Désactivation du traitement Jekyll
file.create("docs/.nojekyll")

message("Rapport prêt pour GitHub Pages.")