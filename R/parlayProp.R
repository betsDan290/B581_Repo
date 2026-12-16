#'Calculate Combined Probabilities
#'
#'
#'This function calculates the combined probability of multiple events happening, assuming 
#'independence unless otherwise specified. 
#'
#' @param probabilities A vector of different events probabilities.
#' @param conditional Defines the probabilities as either conditional or independent. Initialized as NULL.
#' 
#' @return The probability of all events happening.
#' @export
#' 
parlayProp <- function(probabilities){
  #multiply all probablities together
  comboProb <- prod(probabilities / 100) * 100
  return(comboProb)
}