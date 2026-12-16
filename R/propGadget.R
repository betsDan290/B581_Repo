#' Launch a Shiny Application to Calculate Probability
#'
#' This function allows a user to input criteria to calcualte probability through an integrated 
#' interface through a shiny gadget. 
#'
#' 
#' @return The probability of an event happening for the given player with the given criteria.
#' @export

propGadget <- function(){
  ui <- shiny::fluidPage(
    shiny::textInput(inputId = "firstname", label = "Enter a Player's First Name"),
    shiny::textInput(inputId = "lastname", label = "Enter a Player's Last Name"),
    shiny::selectInput(inputId = "year", label = "Select a Year", choices = 1876:2026, selected = 2026),
    shiny::numericInput(inputId = "threshold", label = "Enter the Proposition", value = 2.5),
    shiny::radioButtons(inputId = "position", label = "Select the Player's position", choices = c("Pitcher", "Hitter")),
    shiny::uiOutput("eventSelect"),
    shiny::radioButtons(inputId = "direction", label = "Select Over or Under", choices = c("Over", "Under"), selected = "Over"),
    shiny::actionButton(inputId = "submit", label = "Submit"),
    shiny::h3("Results"),
    shiny::textOutput("result"),
    shiny::textOutput("odds")
  )

  server <- function(input, output){
    output$eventSelect <- shiny::renderUI({
      if(input$position == "Pitcher"){
        shiny::radioButtons(inputId = "event", label = "Select a Proposition", choices = c("Strikeouts", "Runs Allowed"))
      }
      else{
        shiny::radioButtons(inputId = "event", label = "Select a Proposition", choices = c("Hits", "Total Bases"))
      }
    })
    calculate <- shiny::eventReactive(input$submit, {
      year = as.numeric(input$year)
      direction <- tolower(input$direction)
      if(input$event == "Strikeouts"){
        result <- strikeoutsProp(last = input$lastname, first = input$firstname, threshold = input$threshold, 
                                year = year, direction = direction)
      }
      else if(input$event == "Total Bases"){
        result <- totalBasesProp(last = input$lastname, first = input$firstname, threshold = input$threshold, 
                                year = year, direction = direction)
      }
      else if(input$event == "Hits"){
        result <- hitsProp(last = input$lastname, first = input$firstname, threshold = input$threshold, 
                                year = year, direction = direction)
      }
      else if(input$event == "Runs Allowed"){
        result <- runsAllowedProp(last = input$lastname, first = input$firstname, threshold = input$threshold,
                                  year = year, direction = direction)
      }
      return(result)
    })
    output$result <- shiny::renderText({
      result <- calculate()
      if(is.numeric(result)){
        paste("Probability: ", round(result, 2), "%")
      }
      else{
        result
      }
    })
    output$odds <- shiny::renderText({
      result <- calculate()
      odds <- probToOdds(result)
      paste("Odds: ", round(odds, 0))
    })
  }

  shiny::runGadget(shiny::shinyApp(ui = ui, server = server))
}