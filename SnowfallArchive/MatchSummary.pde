/*
  MatchSummary
  Adds up totals across all 100 Snowflake objects once, in the constructor,
  so the legend doesn't have to recount them every frame.
*/

class MatchSummary {

  int wins = 0;
  int losses = 0;
  int draws = 0;
  int totalKills = 0;
  int totalDeaths = 0;
  int totalAcs = 0;
  int matchCount;

  Snowflake[] matches;


  MatchSummary(Snowflake[] allFlakes) {
    matches = allFlakes;
    matchCount = allFlakes.length;

    for (Snowflake flake : allFlakes) {
      if (flake.isWin()) {
        wins++;
      } else if (flake.isDraw()) {
        draws++;
      } else {
        losses++;
      }
      totalKills += flake.kills;
      totalDeaths += flake.deaths;
      totalAcs += flake.acs;
    }
  }


  // Percentage of matches won, for example 40.0
  float winRate() {
    return wins * 100.0 / matchCount;
  }

  // Kills divided by deaths across every match
  float killDeathRatio() {
    if (totalDeaths == 0) {
      return totalKills;
    }
    return totalKills / (float) totalDeaths;
  }

  float averageAcs() {
    return totalAcs / (float) matchCount;
  }

  // How many of the 100 matches were played on one agent
  int gamesOn(String agent) {
    int count = 0;
    for (Snowflake flake : matches) {
      if (flake.agent.equals(agent)) {
        count++;
      }
    }
    return count;
  }
}

