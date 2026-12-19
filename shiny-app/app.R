library(shiny)
library(tidyverse)
library(sortable)
library(bslib)

offsets <- read_csv("VRODv2026-06cleaned.csv") |>
  select(-merged_row_count) |>
  mutate(across(c(project_type, registry)))

default_cols <- c("retire_date", 
  "vintage_year", 
  "qty_credits", 
  "registry", 
  "project_developer", 
  "account_holder", 
  "beneficiary", 
  "project_name", 
  "project_id", 
  "project_type",
  "purpose",
  "project_country",
  "project_state" 
)

ui <- fluidPage(
  theme = bs_theme(
    bg = "#ffffff",
    fg = "#000000",
    primary = "#ff7b00",
    base_font = font_google("Inter"),
    heading_font = font_google("Inter", wght = 600),
    font_scale = 0.9
  ) |>
  bs_add_variables(
    "link-color" = "#000000",
      "link-hover-color" = "#ff7b00"
  ),
  tags$head(tags$style(HTML("
    body { font-size: 13px; }
    .rank-list-item { padding: 2px 6px; font size: 12px; }
    table.dataTable { font-size: 12 px; }
  "))),
  titlePanel(strong("Voluntary Carbon Offset Purchases Search Tool")),
  p(
    strong("Data source: "),
    a("Berkeley Carbon Trading Project's Voluntary Registry Offsets Database v 2026-06",
      href = "https://gspp.berkeley.edu/berkeley-carbon-trading-project/offsets-database", target = "_blank"),
      "Offset purchasing data through June 30, 2026",
      style = "color: #2631c7; margin-top: -10px;"
  ),
  sidebarLayout(
    sidebarPanel(
      width = 3,
      uiOutput("col_picker"),
      actionButton("reset", "Reset to default")
    ),
    mainPanel(
      width = 9,
      DT::dataTableOutput("table")
    )
  )
)

server <- function(input, output, session) {
  output$col_picker <- renderUI({
    input$reset

    bucket_list(
      header = "Drag columns to show, hide, or reorder:",
      group_name = "cols_group",
      orientation = "vertical",
      add_rank_list(
        text = "Hidden",
        labels = setdiff(names(offsets), default_cols),
        input_id = "hidden"
      ),
      add_rank_list(
        text = "Shown",
        labels = default_cols,
        input_id = "cols"
      )
    )
  })
  
  output$table <- renderDataTable({
    req(input$cols)

    wide_cols <- c("project developer", 
      "beneficiary",
      "project_name",
      "project_type",
      "purpose"
    )
    wide_idx <- which(input$cols %in% wide_cols) - 1

    offsets |>
      select(all_of(input$cols)) |>
      DT::datatable(
        class = "compact stripe hover",
        rownames = FALSE,
        filter = "top",
        options = list(
          autoWidth = TRUE,
          scrollX = TRUE,
          columnDefs = list(list(width = "250px", targets = wide_idx)),
          language = list(
            search = "Search all columns:"
          )
        )
      )
  })

}
shinyApp(ui, server)
