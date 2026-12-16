library(baseballprops)
#contains various test cases and examples for the package

#----------------Get Player ID use----------------
#returns a correct Fangraphs player ID
getPlayerID("Ohtani", "Shohei")

#----------------Hits Proposition use----------------
hitsProp("Ohtani", "Shohei", 2.5)
hitsProp("Ohtani", "Shohei", threshold = 2.5, direction = "under")

#----------------Total Bases Proposition use----------------
totalBasesProp("Ohtani", "Shohei", 2.5)
totalBasesProp("Ohtani", "shohei", 2.5, direction = "UNDER")

#----------------Runs Allowed Proposition use----------------
runsAllowedProp("Ohtani", "Shohei", 4.5)
runsAllowedProp("Ohtani", "Shohei", threshold = 4.5, direction = "under")

#-------------Strikeouts Proposition use----------------
strikeoutsProp("Ohtani", "Shohei", 4.5)
strikeoutsProp("Ohtani", "Shohei", 4.5, direction = "under")

#----------------Parlay Proposition use----------------
parlayProp(probabilities = c(strikeoutsProp("Pallante", "Andre", 3.5), 
                             hitsProp("Judge", "Aaron", 1.5, direction = "Under"), 
                             totalBasesProp("Springer", "George", threshold = 3.5, direction = "ovEr")))

#----------------Probability to Odds use----------------
probToOdds(hitsProp("Donovan", "Brendan", threshold = 2.5, year = 2025, direction = "over"))

#----------------Gadget use----------------
#propGadget()
