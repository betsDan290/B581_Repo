#' Calculate Hits Prop Probability
#'
#'This function calculates the probability of a hitter reaching a certain 
#'hits threshold. It takes name (first and last), the threshold number
#'to be reached, and the year of interest.
#'
#' @param last A player's last name.
#' @param first A player's first name.
#' @param threshold Total bases threshold.
#' @param year MLB season year. 
#' @param direction Tells the function to calculate percentage either over or under the threshold.
#' 
#' @return Percentage of games exceeding the threshold.
#' @export
#' 

hitsProp <- function(last, first, threshold, year = 2026, direction = "over"){
  #validate direction
  direction <- tolower(trimws(direction))
  if(!(direction %in% c("over", "under"))){
    stop("Please select a direction (over/under).")
  }
  #validate year
  if(!(is.numeric(year)) || year < 1876 || year > 2026){
    stop("Please enter a valid year.")
  }
  #validate threshold
  if(!is.numeric(threshold) || is.na(threshold)){
    stop("Please enter a valid threshold.")
  }
  #retreive player ID
  playerID <- getPlayerID(last, first)
  #return stats for player
  stats <- baseballr::fg_batter_game_logs(playerid = playerID, year = year)
  #player game totals
  games_total <- sum(!is.na(stats$H))
  #validate games
  if(games_total == 0){
    stop("No valid data for the player entered.")
  }
  #calculate how many games the player had over/under H threshold
  if(direction == "over"){
    H_thres_met <- sum(stats$H > threshold, na.rm = TRUE)
  } 
  else if (direction == "under"){
    H_thres_met <- sum(stats$H < threshold, na.rm = TRUE)
  }
  #percentage
  percent <- (H_thres_met / games_total) * 100
  
  return(percent)
}