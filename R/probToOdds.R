#' Calculate Probability to Odds
#'
#'
#'This function calculates the raw probability conversion to odds based on 
#'the directionality of the probability provided. 
#'
#' @param probability The probability of an event happening.
#' 
#' @return The odds of the same event happening.
#' @export
#' 
probToOdds <- function(probability){
  #convert probability to proportion
  proportion <- probability / 100
  #given if odds are negative or positive, conduct the appropriate calculation
  if(proportion > .5){
    odds <- (proportion / (1 - proportion)) * (-100)
  }
  else if (proportion < 0.5){
    odds <- ((1 - proportion) / (proportion)) * (100)
  }
  else{
    odds <- 100
  }
  return(odds)
}