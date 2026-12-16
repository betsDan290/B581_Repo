
<!-- README.md is generated from README.Rmd. Please edit that file -->

# baseballprops

<!-- badges: start -->
<!-- badges: end -->

The goal of baseballprops is to provide users with functions to scrape
historical game data and calculate the corresponding probabilities and
odds. This would allow any user to compare odds based on historical data
to the odds provided by a given sportsbook to identify discrepancies and
gain a competitive advantage.

Gambling is a game of chance and one can never fully predict the events
of any given game. However, there are still some bets that are more
likely to occur than others and the goal of this package is to allow a
user to easily identify those. This will help inform a user on which
bets to place or not place based upon the results given.

Within the package are functions to calculate the total percentage of
games in which a given player exceeded or did not exceed a given
threshold of an event (ie. strikeouts, hits). This percentage reflects
the historical probability that a player will reach/not reach that
threshold in a subsequent appearance. Other functions included in the
package specify the calculation of probability to odds and joint
probabilities, assuming independence, as would be useful when placing
parlay.

## Installation

You can install the development version of baseballprops from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("betsDan290/B581_Repo")
```

\##Package Functions getPlayerID - Returns a players FanGraphs ID based
on their first and last name. hitsProp - Calculates the historical
percentage of games that a specified hitter had over or under the given
amount of hits in for the designated season. totalBasesProp - Calculates
the historical percentage of games that a specified hitter had over or
under the given amount of total bases in for the designated season.
strikeoutsProp - Calculates the historical percentage of games that a
specified pitcher had over or under the given amount of strikeouts in
for the designated season. runsAllowedProp - Calculates the historical
percentage of games that a specified pitcher had over or under the given
amount of runs allowed in for the designated season. parlayProp -
Calculates the combined probability of invidual probabilities occuring
at once like in a parlay. probToOdds - Converts a singular probability
to American odds. propGadget - Launches an interactive Shiny Gadget for
a user to more easily use specified functions.

For hits, total bases, strikeouts, and runs allowed, the year variable
is automatically set to 2026 with the ability for the user to change it.
Similarly, the direction variable is automatically set to over with the
ability to be changed.

Direction must be either over or under to prevent errors. Year must be
numeric between 1876 and 2026. First and last name must have a value. If
a player with that name is not found, an error will be returned.
Finally, threshold must be defined and numeric to avoid errors.

## Examples and Usage

For example, imagine a user wanted to find Shohei Ohtani’s FanGraphs ID
and then figure out if they should place a bet on Shohei Ohtani having
over 2.5 hits in a game. The user also wanted to use that in a parlay
for the Dodgers game taking Mookie Betts over 2.5 total bases, Blake
Snell over 5.5 strikeouts, and Tanner Scott under 0.5 runs allowed. The
following example would accomplish this goal.

``` r
library(baseballprops)
#return fangraphs id
getPlayerID("Ohtani", "Shohei")
#find probability of Ohtani being over 2.5 hits
hitsProp("Ohtani", "Shohei", threshold = 2.5, year = 2026, direction = "over")
#calculate parlay probability of all listed events
DodgersParlay <- parlayProp(probabilities = c(hitsProp("Ohtani", "Shohei", threshold = 2.5, year = 2026, direction = "over"), totalBasesProp("Betts", "Mookie", 2.5), strikeoutsProp("Snell", "Blake", 5.5), runsAllowedProp("Scott", "Tanner", 0.5, direction = "under")))
#convert the probability to odds
probToOdds(DodgersParlay)
#This combination of functions will generate the odds of these events happening concurrently, given that they are independent from one another. The user can then use the combined odds or the resuts of the individual probabilities to inform their decision on wether to place the bet or not by comparing to the odds given by the sportsbook.

#------Optional Functionality----------
#launch the Shiny Gadget that performs the same calculations but through an interactive interface
propGadget()
```
