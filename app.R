
library(shiny)
library(ggplot2)
library(dplyr)

# ---- Données ----------------------------------------------------------------
url <- "https://ministere-culture.s3.sbg.io.cloud.ovh.net/FREQ_MUSEES/ENTREES_ET_CATEGORIES_DE_PUBLIC.csv"
fichier <- "musees.csv"
if (!file.exists(fichier)) download.file(url, fichier, mode = "wb")

musees <- read.csv(fichier, sep = ";", fileEncoding = "UTF-8") |>
  mutate(total = ifelse(total > 0, total, NA))   # 0 = musée fermé ou non déclarant

c_payant  <- "#2370cd"
c_gratuit <- "#c2185b"
c_focus   <- "#f47230"
c_gris    <- "#9c9c9c"

# ---- Interface --------------------------------------------------------------
ui <- fluidPage(
  theme = bslib::bs_theme(version = 5, primary = c_focus),
  tags$style(".well { background: white; border-radius: 12px; }
              .resume { background: #fff4ee; border-left: 4px solid #f47230;
                        padding: 10px 12px; border-radius: 6px; font-size: 15px; }"),
  titlePanel("Fréquentation des Musées de France"),
  sidebarLayout(
    sidebarPanel(
      h4("Territoire"),
      selectInput("region", "Région", c("Toute la France", sort(unique(musees$region)))),
      selectInput("dep", "Département", "Tous les départements"),
      div(class = "resume", htmlOutput("resume")),
      hr(),
      h4("Période"),
      sliderInput("annees", "1re année = année de référence", 2014, 2024,
                  c(2019, 2024), step = 1, sep = ""),
      hr(),
      h4("Classement"),
      numericInput("top", "Nombre de musées affichés", 10, 5, 30),
      hr(),
      p(em("Source : Ministère de la Culture, data.gouv.fr"))
    ),
    mainPanel(
      tabsetPanel(
        tabPanel("Évolution des entrées",
                 plotOutput("indice"), plotOutput("nb_musees", height = "250px")),
        tabPanel("Payant / gratuit", plotOutput("aires")),
        tabPanel("Musées", plotOutput("top"), plotOutput("segments")),
        tabPanel("Territoires", plotOutput("territoires", height = "500px"))
      )
    )
  )
)

# ---- Serveur ----------------------------------------------------------------
server <- function(input, output, session) {
  
  # La liste des départements 
  observeEvent(input$region, {
    deps <- if (input$region == "Toute la France") character(0) else
      sort(unique(musees$departement[musees$region == input$region]))
    updateSelectInput(session, "dep", choices = c("Tous les départements", deps))
  })
  
  # Données filtrées par période et territoire
  donnees <- reactive({
    d <- filter(musees, annee >= input$annees[1], annee <= input$annees[2])
    if (input$region != "Toute la France") d <- filter(d, region == input$region)
    if (input$dep != "Tous les départements") d <- filter(d, departement == input$dep)
    d
  })
  
  # Résumé du territoire choisi
  output$resume <- renderUI({
    lieu <- if (input$region == "Toute la France") "Toute la France" else
      if (input$dep == "Tous les départements") input$region else
        paste(input$region, "›", input$dep)
    n <- n_distinct(donnees()$IDPatrimostat[donnees()$annee == input$annees[2] &
                                              !is.na(donnees()$total)])
    HTML(paste0("<b>", lieu, "</b><br>", n, " musées avec des entrées en ", input$annees[2]))
  })
  
  # Périmètre constant : musées qui ont déclaré CHAQUE année de la période
  perimetre <- reactive({
    nb_annees <- input$annees[2] - input$annees[1] + 1
    donnees() |>
      filter(!is.na(total)) |>
      group_by(IDPatrimostat) |>
      filter(n() == nb_annees) |>
      ungroup()
  })
  
  
  output$indice <- renderPlot({
    perimetre() |>
      group_by(annee) |>
      summarise(total = sum(total)) |>
      mutate(indice = 100 * total / first(total)) |>
      ggplot(aes(annee, indice)) +
      geom_hline(yintercept = 100, colour = "black") +
      geom_line(colour = c_focus, linewidth = 1) +
      geom_point(colour = c_focus, size = 2) +
      scale_y_continuous(limits = c(0, NA)) +
      labs(title = "Évolution de la fréquentation (nombre d'entrées)",
           subtitle = paste0("Périmètre constant : ", n_distinct(perimetre()$IDPatrimostat),
                             " musées présents chaque année"),
           x = NULL, y = paste0("Indice du nombre d'entrées (", input$annees[1], " = 100)")) +
      theme_minimal(base_size = 14)
  })
  
  # Nombre de musées 
  output$nb_musees <- renderPlot({
    donnees() |>
      filter(!is.na(total)) |>
      count(annee) |>
      ggplot(aes(annee, n)) +
      geom_col(fill = c_gris) +
      labs(title = "Nombre de musées déclarants", x = NULL, y = NULL) +
      theme_minimal(base_size = 14)
  })
  
  # 2. Payant / gratuit
  output$aires <- renderPlot({
    perimetre() |>
      group_by(annee) |>
      summarise(Payant = sum(payant, na.rm = TRUE), Gratuit = sum(gratuit, na.rm = TRUE)) |>
      tidyr::pivot_longer(-annee, names_to = "type", values_to = "entrees") |>
      ggplot(aes(annee, entrees / 1e6, fill = type)) +
      geom_area() +
      scale_fill_manual(values = c(Payant = c_payant, Gratuit = c_gratuit)) +
      labs(title = "Entrées payantes et gratuites (périmètre constant)",
           x = NULL, y = "Millions d'entrées", fill = NULL) +
      theme_minimal(base_size = 14)
  })
  
  # 3a. Classement 
  output$top <- renderPlot({
    donnees() |>
      filter(annee == input$annees[2], !is.na(total)) |>
      slice_max(total, n = input$top) |>
      mutate(idf = ifelse(region == "Île-de-France", "Île-de-France", "Autres régions")) |>
      ggplot(aes(total / 1e6, reorder(nom_du_musee, total), fill = idf)) +
      geom_col() +
      scale_fill_manual(values = c("Île-de-France" = c_focus, "Autres régions" = c_gris)) +
      labs(title = paste("Musées les plus fréquentés en", input$annees[2]),
           x = "Millions d'entrées", y = NULL, fill = NULL) +
      theme_minimal(base_size = 14)
  })
  
  # 3b. Segments de taille : part des musées vs part des visiteurs
  output$segments <- renderPlot({
    d <- donnees() |>
      filter(annee == input$annees[2], !is.na(total)) |>
      mutate(taille = cut(total, c(0, 5e3, 2e4, 1e5, 1e6, Inf), right = FALSE,
                          labels = c("Moins de 5 000", "5 000 à 20 000", "20 000 à 100 000",
                                     "100 000 à 1 million", "Plus d'1 million")))
    validate(need(nrow(d) > 0, "Aucun musée avec des entrées sur ce territoire cette année-là."))
    petits <- d$total < 2e4
    titre <- paste0(round(100 * mean(petits)), " % des musées reçoivent moins de 20 000 visiteurs, ",
                    "mais seulement ", round(100 * sum(d$total[petits]) / sum(d$total)),
                    " % des entrées")
    d |>
      group_by(taille, .drop = FALSE) |>
      summarise(`Part des musées` = 100 * n() / nrow(d),
                `Part des visiteurs` = 100 * sum(total) / sum(d$total)) |>
      tidyr::pivot_longer(-taille, names_to = "mesure", values_to = "pct") |>
      ggplot(aes(pct, taille, fill = mesure)) +
      geom_col(width = 0.7) +
      geom_text(aes(label = paste0(round(pct), " %")), hjust = -0.2, size = 5) +
      facet_wrap(~mesure) +
      scale_fill_manual(values = c(c_gris, c_focus), guide = "none") +
      scale_x_continuous(limits = c(0, 100), expand = c(0, 0)) +
      labs(title = titre,
           subtitle = paste("Musées classés selon leur nombre d'entrées en", input$annees[2]),
           x = NULL, y = NULL) +
      theme_minimal(base_size = 14) +
      theme(panel.grid = element_blank(), axis.text.x = element_blank(),
            strip.text = element_text(face = "bold", size = 15, hjust = 0),
            plot.title = element_text(face = "bold"))
  })
  
  # 4. Évolution du nombre d'entrées par territoire : régions, ou départements si une région est choisie
  output$territoires <- renderPlot({
    niveau <- if (input$region == "Toute la France") "region" else "departement"
    perimetre() |>
      filter(annee %in% input$annees) |>
      group_by(zone = .data[[niveau]], annee) |>
      summarise(total = sum(total), .groups = "drop") |>
      group_by(zone) |>
      summarise(evolution = 100 * (last(total) / first(total) - 1)) |>
      ggplot(aes(evolution, reorder(zone, evolution), fill = evolution > 0)) +
      geom_col(width = 0.7) +
      geom_vline(xintercept = 0, colour = "black") +
      geom_text(aes(label = paste0(ifelse(evolution > 0, "+", ""), round(evolution), " %"),
                    hjust = ifelse(evolution > 0, -0.15, 1.15)), size = 4.5) +
      scale_x_continuous(expand = expansion(mult = 0.2)) +
      scale_fill_manual(values = c("TRUE" = "#1a9850", "FALSE" = "#d73027"),
                        labels = c("TRUE" = "Hausse", "FALSE" = "Baisse")) +
      labs(title = "Évolution de la fréquentation (nombre d'entrées)",
           subtitle = paste(input$annees[1], "→", input$annees[2], "par",
                            ifelse(niveau == "region", "région", "département"),
                            "(périmètre constant)"),
           x = "Évolution du nombre d'entrées (%)", y = NULL, fill = NULL) +
      theme_minimal(base_size = 14) +
      theme(panel.grid.major.y = element_blank(), plot.title = element_text(face = "bold"))
  })
}

shinyApp(ui, server)

