
# ==================================================
# VISUALISATIONS - CYCLISTIC 2025
# ==================================================

# 0. PRÉPARATION ------------------------------------

# Chargement des bibliothèques
source("R/01_packages.R")

# Chargement des résultats statistiques
resultats <- readRDS(
  "data/processed/resultats_analyse.rds"
)

# Récupération des tableaux
repartition_globale <- resultats$repartition_globale
trajets_jour_2025 <- resultats$trajets_jour_2025
comparaison_weekend <- resultats$comparaison_weekend
durees_trajets <- resultats$durees_trajets
trajets_heure <- resultats$trajets_heure
trajets_heure_periode <- resultats$trajets_heure_periode
trajets_mois <- resultats$trajets_mois
types_velos <- resultats$types_velos

# Création du dossier des graphiques
dir.create(
  "figures",
  showWarnings = FALSE,
  recursive = TRUE
)

# Palette commune des couleurs
couleurs_utilisateurs <- c(
  casual = "#F8766D",
  member = "#00BFC4"
)

# Traduction des catégories
labels_utilisateurs <- c(
  casual = "Occasionnels",
  member = "Membres annuels"
)

# Traduction des mois
mois_fr <- c(
  "Jan", "Fév", "Mars", "Avr",
  "Mai", "Juin", "Juil", "Août",
  "Sept", "Oct", "Nov", "Déc"
)

# Thème graphique commun
theme_cyclistic <- theme_minimal() +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 15
    ),
    plot.subtitle = element_text(size = 11),
    legend.position = "bottom",
    panel.grid.minor = element_blank()
  )


# 1. RÉPARTITION GLOBALE DES TRAJETS -----------------

graphique_global <- ggplot(
  repartition_globale,
  aes(
    x = member_casual,
    y = proportion,
    fill = member_casual
  )
) +
  geom_col(width = 0.5) +
  geom_text(
    aes(
      label = paste0(round(proportion, 1), " %")
    ),
    vjust = -0.5
  ) +
  scale_fill_manual(
    values = couleurs_utilisateurs
  ) +
  scale_x_discrete(
    labels = labels_utilisateurs
  ) +
  scale_y_continuous(
    breaks = seq(0, 100, by = 20),
    expand = expansion(mult = c(0, 0.05))
  ) +
  coord_cartesian(ylim = c(0, 100)) +
  labs(
    title = "Répartition globale des trajets",
    subtitle = "Cyclistic — Année 2025",
    x = "Catégorie d'utilisateur",
    y = "Part des trajets (%)",
    caption = "Source : données Divvy, 2025"
  ) +
  theme_cyclistic +
  theme(legend.position = "none")

print(graphique_global)


# 2. RÉPARTITION PAR JOUR DE LA SEMAINE --------------

graph_jour <- ggplot(
  trajets_jour_2025,
  aes(
    x = day_of_week,
    y = proportion,
    fill = member_casual
  )
) +
  geom_col(
    position = "dodge",
    width = 0.7
  ) +
  scale_fill_manual(
    values = couleurs_utilisateurs,
    labels = labels_utilisateurs
  ) +
  labs(
    title = "Cyclistic : utilisation hebdomadaire",
    subtitle = "Répartition des trajets en 2025",
    x = "Jour de la semaine",
    y = "Proportion des trajets (%)",
    fill = "Type d'utilisateur",
    caption = "Source : données Divvy, 2025"
  ) +
  theme_cyclistic

print(graph_jour)


# 3. COMPARAISON SEMAINE ET WEEK-END -----------------

graph_weekend <- ggplot(
  comparaison_weekend,
  aes(
    x = periode,
    y = proportion,
    fill = member_casual
  )
) +
  geom_col(
    position = position_dodge(width = 0.7),
    width = 0.6
  ) +
  geom_text(
    aes(
      label = paste0(round(proportion, 1), " %")
    ),
    position = position_dodge(width = 0.7),
    vjust = -0.5,
    size = 3.5
  ) +
  scale_fill_manual(
    values = couleurs_utilisateurs,
    labels = labels_utilisateurs
  ) +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.15))
  ) +
  labs(
    title = "Cyclistic : semaine et week-end",
    subtitle = "Comparaison des comportements des utilisateurs",
    x = "Période de la semaine",
    y = "Proportion des trajets (%)",
    fill = "Type d'utilisateur",
    caption = "Source : données Divvy, 2025"
  ) +
  theme_cyclistic

print(graph_weekend)


# 4. RÉPARTITION SELON LES HORAIRES ------------------

graph_heure <- ggplot(
  trajets_heure,
  aes(
    x = hour,
    y = proportion,
    color = member_casual
  )
) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 1.5) +
  scale_color_manual(
    values = couleurs_utilisateurs,
    labels = labels_utilisateurs
  ) +
  scale_x_continuous(
    breaks = seq(0, 23, by = 2)
  ) +
  labs(
    title = "Cyclistic : horaires de déplacement",
    subtitle = "Répartition des trajets selon l'heure",
    x = "Heure de départ",
    y = "Proportion des trajets (%)",
    color = "Type d'utilisateur",
    caption = "Source : données Divvy, 2025"
  ) +
  theme_cyclistic

print(graph_heure)


# 5. HORAIRES : SEMAINE ET WEEK-END ------------------

graph_heure_periode <- ggplot(
  trajets_heure_periode,
  aes(
    x = hour,
    y = proportion,
    color = member_casual
  )
) +
  geom_line(linewidth = 1.1) +
  facet_wrap(~ periode) +
  scale_color_manual(
    values = couleurs_utilisateurs,
    labels = labels_utilisateurs
  ) +
  scale_x_continuous(
    breaks = seq(0, 23, by = 3)
  ) +
  labs(
    title = "Cyclistic : horaires selon la période",
    subtitle = "Comparaison semaine et week-end",
    x = "Heure de départ",
    y = "Proportion des trajets (%)",
    color = "Type d'utilisateur",
    caption = "Source : données Divvy, 2025"
  ) +
  theme_cyclistic

print(graph_heure_periode)


# 6. ANALYSE DE LA SAISONNALITÉ ----------------------

graph_mois <- ggplot(
  trajets_mois,
  aes(
    x = month,
    y = proportion,
    color = member_casual
  )
) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2) +
  scale_color_manual(
    values = couleurs_utilisateurs,
    labels = labels_utilisateurs
  ) +
  scale_x_continuous(
    breaks = 1:12,
    labels = mois_fr
  ) +
  labs(
    title = "Cyclistic : saisonnalité des trajets",
    subtitle = "Répartition mensuelle des trajets en 2025",
    x = "Mois",
    y = "Proportion des trajets (%)",
    color = "Type d'utilisateur",
    caption = "Source : données Divvy, 2025"
  ) +
  theme_cyclistic

print(graph_mois)


# 7. ANALYSE DES TYPES DE VÉLOS ----------------------

graph_velos <- ggplot(
  types_velos,
  aes(
    x = member_casual,
    y = proportion,
    fill = rideable_type
  )
) +
  geom_col(width = 0.6) +
  scale_x_discrete(
    labels = labels_utilisateurs
  ) +
  scale_fill_discrete(
    labels = c(
      classic_bike = "Vélo classique",
      electric_bike = "Vélo électrique",
      electric_scooter = "Trottinette électrique",
      docked_bike = "Vélo avec station"
    )
  ) +
  labs(
    title = "Cyclistic : types de véhicules utilisés",
    subtitle = "Répartition selon la catégorie d'utilisateur",
    x = "Type d'utilisateur",
    y = "Proportion des trajets (%)",
    fill = "Type de véhicule",
    caption = "Source : données Divvy, 2025"
  ) +
  theme_cyclistic

print(graph_velos)


# 8. COMPARAISON DES DURÉES DE TRAJET ----------------

graphique_durees <- ggplot(
  durees_trajets,
  aes(
    x = member_casual,
    y = duree_mediane,
    fill = member_casual
  )
) +
  geom_col(width = 0.5) +
  geom_text(
    aes(
      label = paste0(round(duree_mediane, 2), " min")
    ),
    vjust = -0.5
  ) +
  scale_fill_manual(
    values = couleurs_utilisateurs
  ) +
  scale_x_discrete(
    labels = labels_utilisateurs
  ) +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.15))
  ) +
  labs(
    title = "Durée médiane des trajets",
    subtitle = "Cyclistic — Année 2025",
    x = "Catégorie d'utilisateur",
    y = "Durée médiane (minutes)",
    caption = "Source : données Divvy, 2025"
  ) +
  theme_cyclistic +
  theme(legend.position = "none")

print(graphique_durees)


# 9. ENREGISTREMENT DES GRAPHIQUES -------------------

# Répartition globale
ggsave(
  "figures/repartition_globale.png",
  plot = graphique_global,
  width = 9,
  height = 6,
  dpi = 300,
  bg = "white"
)

# Répartition hebdomadaire
ggsave(
  "figures/repartition_jours.png",
  plot = graph_jour,
  width = 9,
  height = 5,
  dpi = 300,
  bg = "white"
)

# Comparaison semaine et week-end
ggsave(
  "figures/comparaison_weekend.png",
  plot = graph_weekend,
  width = 9,
  height = 5,
  dpi = 300,
  bg = "white"
)

# Répartition horaire
ggsave(
  "figures/horaires.png",
  plot = graph_heure,
  width = 9,
  height = 5,
  dpi = 300,
  bg = "white"
)

# Horaires selon la période
ggsave(
  "figures/horaires_semaine_weekend.png",
  plot = graph_heure_periode,
  width = 9,
  height = 5,
  dpi = 300,
  bg = "white"
)

# Saisonnalité
ggsave(
  "figures/saisonnalite.png",
  plot = graph_mois,
  width = 9,
  height = 5,
  dpi = 300,
  bg = "white"
)

# Types de vélos
ggsave(
  "figures/types_velos.png",
  plot = graph_velos,
  width = 9,
  height = 5,
  dpi = 300,
  bg = "white"
)

# Durées des trajets
ggsave(
  "figures/durees_trajets.png",
  plot = graphique_durees,
  width = 9,
  height = 6,
  dpi = 300,
  bg = "white"
)


# 10. FIN DU SCRIPT ---------------------------------

message("Visualisations terminées avec succès.")

message(
  "Les 8 graphiques ont été enregistrés dans le dossier figures."
)
