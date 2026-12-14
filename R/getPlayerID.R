#' Get a Players FanGraphs ID
#'
#'This function retrieves the FanGraphs ID of a player based on the name
#'specified by the user. 
#'
#' @param last A player's last name.
#' @param first A player's first name.
#' 
#' @return A FanGraphs player ID
#' @export
getPlayerID <- function(last, first){
  #trim whitespace
  last <- trimws(last)
  first <- trimws(first)
  #uses baseballr lookup function
  playerData <- suppressMessages(baseballr::playerid_lookup(last_name = stringr::str_to_title(last)))
  match <- playerData[tolower(playerData$last_name) == tolower(last) &
                        tolower(playerData$first_name) == tolower(first),]
  if(nrow(match) == 0){
    stop("No matching players found.")
  }
  playerID <- unique(match$fangraphs_id[!is.na(match$fangraphs_id)])
  if(length(playerID) == 0){
    stop("No data available for this player.")
  }
  return(playerID)
}