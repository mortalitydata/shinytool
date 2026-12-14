# Mortality data preparation tools
# One Shiny app with a tab for each flowchart and data tool.
# Needs the packages: shiny, bslib (version 0.5.0 or newer)
#
# The flowcharts and tools are the HTML pages in the "www" folder. Shiny serves
# that folder automatically, and each tab shows one page. Everything the user
# types stays in their browser; the app never receives it.

library(shiny)
library(bslib)

page_frame <- function(file, title) {
  tags$iframe(
    src = file,
    title = title,
    class = "tool-frame",
    loading = "lazy"
  )
}

tool_tab <- function(title, file, value = file) {
  nav_panel(title, value = value, page_frame(file, title))
}

instructions_ui <- div(
  class = "instructions",
  h2("Instructions"),
  p("Please read through these instructions before using the flowcharts."),
  h3("What is included"),
  tags$ul(
    tags$li(tags$b("Flowchart 1: Fact of death."), " Preparing fact of death data."),
    tags$li(tags$b("Flowchart 2: Cause of death (MCCD)."),
            " Preparing cause of death data where cause was ascertained through medical certification."),
    tags$li(tags$b("Flowchart 3a: Verbal autopsy (CCVA)."),
            " Preparing cause of death data from computer-coded verbal autopsy."),
    tags$li(tags$b("Flowchart 3b: Verbal autopsy (PCVA)."),
            " Preparing cause of death data from physician-certified verbal autopsy."),
    tags$li(tags$b("0.1 Mortality data."), " Record the number of deaths by age and sex."),
    tags$li(tags$b("0.2 Population data."),
            " Record population data, used to estimate registration completeness and other measures."),
    tags$li(tags$b("0.3 Summary statistics."),
            " Record key attributes of the dataset, needed for the flowcharts and data usability statements."),
    tags$li(tags$b("A2 Age redistribution."),
            " A sample table showing how it works, and a table for your own data."),
    tags$li(tags$b("A3 Calculating completeness."),
            " Estimate death registration completeness with the Adair-Lopez method. Country random effects are included."),
    tags$li(tags$b("A4 Adjustment."),
            " A sample table showing how adjustment works, and a table for your own data.")
  ),
  p("Each data tool can download your entries as a CSV file. Nothing you enter is saved,",
    " so download your CSV before you leave."),
  h3("Using the flowcharts"),
  p("We recommend that representatives from each key agency in the national CRVS system work through",
    " the flowcharts together, ideally in a workshop. This usually includes staff from the civil",
    " registration office, the policy and planning or health information unit of the Ministry of Health,",
    " and the National Statistics Office."),
  p("Work through each flowchart until you reach an endpoint. Then complete the relevant questions in",
    " the data usability statement, prepare the dataset for analysis (if applicable), and save a copy of",
    " the final dataset and its data usability statement in a secure location agreed by the team."),
  h3("What the colours mean"),
  tags$ul(
    tags$li(tags$b("Blue outline:"), " a yes/no question for the team to discuss."),
    tags$li(tags$b("Orange box:"), " a technique or step to apply."),
    tags$li(tags$b("Green box:"), " an endpoint, with the next instructions."),
    tags$li(tags$b("Grey outline:"), " the start.")
  )
)

ui <- page_navbar(
  title = "Mortality data flowcharts and tools",
  id = "tabs",
  theme = bs_theme(version = 5, bg = "#f5f7f8", fg = "#15262e", primary = "#1b57c7"),
  fillable = TRUE,
  header = tags$head(
    tags$style(HTML("
      .tool-frame { width: 100%; height: calc(100vh - 90px); min-height: 600px;
                    border: 0; display: block; }
      .instructions { max-width: 860px; margin: 24px auto; padding: 0 16px; }
    "))
  ),
  nav_panel("Instructions", value = "instructions", instructions_ui),
  nav_menu(
    "Flowcharts",
    tool_tab("1. Fact of death", "flowchart-1-fact-of-death.html"),
    tool_tab("2. Cause of death (MCCD)", "flowchart-2-cause-of-death-mccd.html"),
    tool_tab("3a. Verbal autopsy (CCVA)", "flowchart-3a-cause-of-death-ccva.html"),
    tool_tab("3b. Verbal autopsy (PCVA)", "flowchart-3b-cause-of-death-pcva.html")
  ),
  nav_menu(
    "Data tools",
    tool_tab("0.1 Mortality data", "mortality-data.html"),
    tool_tab("0.2 Population data", "population-data.html"),
    tool_tab("0.3 Summary statistics", "summary-stats.html"),
    tool_tab("A2 Age redistribution", "age-redistribution.html"),
    tool_tab("A3 Calculating completeness", "completeness-adair-lopez.html"),
    tool_tab("A4 Adjustment", "adjustment.html")
  )
)

server <- function(input, output, session) {
  # No server logic is needed: the tools run in the browser.
}

shinyApp(ui, server)
