/*
  Legend
  The panel on the right that explains how to read a snowflake,
  lists the agent colours and shows totals from MatchSummary.
*/

class Legend {

  int left;
  int top;
  int panelWidth;
  int panelHeight;

  String[] keyLines = {
    "Colour  = agent I played",
    "Size  = combat score (ACS)",
    "Arms  = kills (one arm per kill)",
    "Twigs on each arm  = assists",
    "Dots in the middle ring  = deaths",
    "Glowing halo  = win",
    "Dashed ring  = draw",
    "Gold centre  = top 3 or MVP",
    "Sparkle  = clutch, 4k or ace",
    "Spin  = damage delta",
    "   clockwise = dealt more than I took",
    "   anticlockwise = took more"
  };


  Legend(int panelLeft, int panelTop) {
    left = panelLeft;
    top = panelTop;
    panelWidth = width - left - 30;
    panelHeight = CELL * 10 + 10;
  }


  void display() {
    drawBackground();
    textFont(bodyFont);
    textAlign(LEFT, TOP);

    drawKey(top);
    drawAgents(top + 290);
    drawTotals(top + 490);
    drawControls(top + 600);
  }


  void drawBackground() {
    noStroke();
    fill(8, 12, 30, 170);
    rect(left - 16, top - 10, panelWidth + 16, panelHeight, 6);
  }


  void drawHeading(String heading, int y) {
    fill(240, 246, 255);
    text(heading, left, y);
  }


  void drawKey(int y) {
    drawHeading("HOW TO READ A FLAKE", y);
    fill(205, 218, 240);
    for (int i = 0; i < keyLines.length; i++) {
      text(keyLines[i], left, y + 28 + i * 20);
    }
  }


  // A coloured dot, the agent name and how many matches I played on them.
  void drawAgents(int y) {
    drawHeading("AGENTS", y);
    for (int i = 0; i < palette.agentNames.length; i++) {
      String agent = palette.agentNames[i];
      int rowY = y + 25 + i * 20;

      noStroke();
      fill(palette.colourFor(agent));
      ellipse(left + 7, rowY + 7, 11, 11);

      fill(205, 218, 240);
      text(agent + "  (" + summary.gamesOn(agent) + ")", left + 20, rowY);
    }
  }


  void drawTotals(int y) {
    drawHeading("ALL 100 MATCHES", y);
    fill(205, 218, 240);
    text(summary.wins + " wins, " + summary.losses + " losses, " + summary.draws + " draws", left, y + 24);
    text(summary.totalKills + " kills, " + summary.totalDeaths + " deaths", left, y + 44);
    text("Win rate " + round(summary.winRate()) + "%   K/D " + nf(summary.killDeathRatio(), 0, 2)
      + "   avg ACS " + round(summary.averageAcs()), left, y + 64);
  }


  // The R line changes so it always says what pressing R will do next.
  void drawControls(int y) {
    fill(150, 170, 210);
    text("S  sort by date / score", left, y);
    if (winsOnly) {
      text("R  show all matches", left, y + 20);
    } else {
      text("R  show wins only", left, y + 20);
    }
    text("V  reverse the order", left, y + 40);
  }
}



