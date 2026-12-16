#'Calculate Combined Probabilities
#'
#'
#'This function calculates the combined probability of multiple events happening, assuming 
#'independence unless otherwise specified. 
#'
#' @param probabilities A vector of different events probabilities.
#' 
#' @return The probability of all events happening.
#' @export
#' 
parlayProp <- function(probabilities){
  #multiply all probablities together
  comboProb <- prod(probabilities / 100) * 100
  return(comboProb)
}