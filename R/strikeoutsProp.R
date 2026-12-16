#' Calculate Strikeout Prop Probability
#'
#'This function calculates the probability of a pitcher reaching a certain 
#'strikout threshold. It takes name (first and last), the threshold number
#'to be reached, and the year of interest.
#'
#' @param last A player's last name.
#' @param first A player's first name.
#' @param threshold Strikeout threshold.
#' @param year MLB season year. 
#' @param direction Selects either over or under for calculation.
#' 
#' @return Percentage of games exceeding the threshold.
#' @export
strikeoutsProp <- function(last, first, threshold, year = 2026, direction = "over"){
  #validate direction
  direction <- tolower(trimws(direction))
  if(!(direction %in% c("over", "under"))){
    stop("Please select a direction (over/under).")
  }
  #vaidate year
  if(!(is.numeric(year)) || year < 1876 || year > 2026){
    stop("Please enter a valid year.")
  }
  #validate threshold
  if(!is.numeric(threshold) || is.na(threshold) || missing(threshold) || threshold < 0){
    stop("Please enter a valid threshold.")
  }
  
  #access playerid through call to helper function
  playerID <- getPlayerID(last, first)
  #grab all stats for that pitcher in that year
  stats <- baseballr::fg_pitcher_game_logs(playerid = playerID, year = year)
  #pitcher games total
  games_total <- sum(!is.na(stats$SO))
  #validate games
  if(games_total == 0){
    stop("No valid data for the player entered.")
  }
  #calculate how many games the pitcher had over/under K threshold
  if(direction == "over"){
    K_thres_met <- sum(stats$SO > threshold, na.rm = TRUE)
  } 
  else if (direction == "under"){
    K_thres_met <- sum(stats$SO < threshold, na.rm = TRUE)
  }
  #percentage
  percent <- (K_thres_met / games_total) * 100
  
  return(percent)
}