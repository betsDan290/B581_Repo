#' Calculate Total Bases Prop Probability
#'
#'This function calculates the probability of a hitter reaching a certain 
#'total bases threshold. It takes name (first and last), the threshold number
#'to be reached, and the year of interest.
#'
#' @param last A player's last name.
#' @param first A player's first name.
#' @param threshold Total bases threshold.
#' @param year MLB season year. 
#' @param direction Selects either over or under for calculation.
#' 
#' @return Percentage of games exceeding the threshold.
#' @export
#' 
totalBasesProp <- function(last, first, threshold, year = 2026, direction = "over"){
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
  
  #total bases is not returned by fg_batter_game_logs, calculate independently
  total_bases <- (stats$`1B` + (2 * stats$`2B`) + (3 * stats$`3B`) + (4 * stats$`HR`))
  
  #calculate how many games the pitcher had over/under base threshold
  if(direction == "over"){
    TB_thres_met <- sum(total_bases > threshold, na.rm = TRUE)
  } 
  else if (direction == "under"){
    TB_thres_met <- sum(total_bases < threshold, na.rm = TRUE)
  }
  
  #player games total
  games_total <- sum(!is.na(total_bases))
  
  #validate games
  if(games_total == 0){
    stop("No valid data for the player entered.")
  }
  
  

  percent <- (TB_thres_met / games_total) * 100
  
  return(percent)
}