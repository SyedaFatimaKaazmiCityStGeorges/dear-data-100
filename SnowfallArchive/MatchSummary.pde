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
  int totalMoodChange = 0;
  int placeholderRows = 0;   // rows of personal.csv still marked "placeholder"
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
      totalMoodChange += flake.moodChange();
      if (flake.isPlaceholder) {
        placeholderRows++;
      }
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


  // Average mood change per match, for example +0.3
  float averageMoodChange() {
    return totalMoodChange / (float) matchCount;
  }

  // Average mood change in matches where this genre was playing.
  // Returns 0 if I never played with that genre.
  float moodChangeWith(String genre) {
    int total = 0;
    int count = 0;
    for (Snowflake flake : matches) {
      if (flake.musicGenre.equals(genre)) {
        total += flake.moodChange();
        count++;
      }
    }
    if (count == 0) {
      return 0;
    }
    return total / (float) count;
  }

  // How many matches had this music genre playing
  int gamesWith(String genre) {
    int count = 0;
    for (Snowflake flake : matches) {
      if (flake.musicGenre.equals(genre)) {
        count++;
      }
    }
    return count;
  }

  // How many matches teammates reacted to my gender in this way
  int reactionCount(String reaction) {
    int count = 0;
    for (Snowflake flake : matches) {
      if (flake.genderReaction.equals(reaction)) {
        count++;
      }
    }
    return count;
  }

  // How many matches used this kind of comms (None, Text or Voice)
  int commsCount(String kind) {
    int count = 0;
    for (Snowflake flake : matches) {
      if (flake.comms.equals(kind)) {
        count++;
      }
    }
    return count;
  }
}
