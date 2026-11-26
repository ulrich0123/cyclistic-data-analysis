# ==========================================
# 08 - Génération du rapport Quarto
# ==========================================

message("Génération du rapport Quarto...")

quarto::quarto_render(
  input = "reports/rapport_cyclistic.qmd",
  output_format = "html"
)

message("Rapport Quarto généré avec succès.")