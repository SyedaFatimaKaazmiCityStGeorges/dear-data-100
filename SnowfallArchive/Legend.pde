/*
  Legend
  The panel on the right, in two columns:
    left column   THE GAME: how to read the crystal, agent colours, match totals
    right column  ME: mood ring, music notes, comms bubbles, and what my log shows
*/

class Legend {

  int left;
  int top;
  int panelWidth;
  int panelHeight;
  int secondColumn;      // x where the right-hand column starts

  String[] gameLines = {
    "Colour  = agent I played",
    "Size  = combat score (ACS)",
    "Arms  = kills",
    "Twigs on each arm  = assists",
    "Dots in the middle  = deaths",
    "Glowing halo  = win",
    "Dashed ring  = draw",
    "Gold centre  = top 3 or MVP",
    "Sparkle  = clutch, 4k or ace",
    "Spin  = damage delta",
    "   clockwise = dealt more than I took"
  };


  Legend(int panelLeft, int panelTop) {
    left = panelLeft;
    top = panelTop;
    panelWidth = width - left - 24;
    panelHeight = CELL * 10 + 10;
    secondColumn = left + panelWidth / 2 + 4;
  }


  void display() {
    drawBackground();
    textFont(bodyFont);
    textAlign(LEFT, TOP);

    drawGameKey(left, top);
    drawAgents(left, top + 262);
    drawTotals(left, top + 440);
    drawControls(left, top + 530);

    drawMeKey(secondColumn, top);
    drawMusic(secondColumn, top + 228);
    drawSocial(secondColumn, top + 420);
  }


  void drawBackground() {
    noStroke();
    fill(8, 12, 30, 170);
    rect(left - 16, top - 10, panelWidth + 16, panelHeight, 6);

    // a faint divider between the two columns
    stroke(255, 30);
    strokeWeight(1);
    line(secondColumn - 14, top, secondColumn - 14, top + panelHeight - 20);
  }


  void drawHeading(String heading, int x, int y) {
    fill(240, 246, 255);
    text(heading, x, y);
  }


  // ---------- left column: the game ----------

  void drawGameKey(int x, int y) {
    drawHeading("THE GAME", x, y);
    fill(205, 218, 240);
    for (int i = 0; i < gameLines.length; i++) {
      text(gameLines[i], x, y + 24 + i * 20);
    }
  }


  void drawAgents(int x, int y) {
    drawHeading("AGENTS", x, y);
    for (int i = 0; i < palette.agentNames.length; i++) {
      String agent = palette.agentNames[i];
      int rowY = y + 22 + i * 19;

      noStroke();
      fill(palette.colourFor(agent));
      ellipse(x + 6, rowY + 7, 10, 10);

      fill(205, 218, 240);
      text(agent + "  (" + summary.gamesOn(agent) + ")", x + 18, rowY);
    }
  }


  void drawTotals(int x, int y) {
    drawHeading("ALL 100 MATCHES", x, y);
    fill(205, 218, 240);
    text(summary.wins + " wins, " + summary.losses + " losses, " + summary.draws + " draws", x, y + 22);
    text("Win rate " + round(summary.winRate()) + "%   K/D " + nf(summary.killDeathRatio(), 0, 2), x, y + 42);
    text("Average ACS " + round(summary.averageAcs()), x, y + 62);
  }


  // Each line says what pressing that key will do next.
  void drawControls(int x, int y) {
    fill(150, 170, 210);
    text(sortMode == BY_SCORE ? "S  back to date order" : "S  sort by combat score", x, y);
    text(sortMode == BY_MOOD ? "M  back to date order" : "M  sort by mood change", x, y + 20);
    text("V  reverse the order", x, y + 40);
    text(winsOnly ? "R  show all matches" : "R  show wins only", x, y + 60);
  }


  // ---------- right column: me ----------

  void drawMeKey(int x, int y) {
    drawHeading("ME", x, y);

    // mood ring samples
    drawRingSample(x + 8, y + 32, color(255, 150, 190), 2.2);
    drawRingSample(x + 8, y + 52, color(170, 180, 200), 0.8);
    drawRingSample(x + 8, y + 72, color(100, 170, 255), 2.2);
    fill(205, 218, 240);
    text("Mood went up", x + 22, y + 25);
    text("Mood stayed the same", x + 22, y + 45);
    text("Mood went down", x + 22, y + 65);
    text("Thicker ring = bigger change", x, y + 88);

    // comms bubble samples
    drawBubbleSample(x + 8, y + 122, true, color(240, 246, 255));
    drawBubbleSample(x + 8, y + 142, false, color(240, 246, 255));
    fill(205, 218, 240);
    text("Bubble filled = voice chat", x + 22, y + 115);
    text("Bubble outline = text chat", x + 22, y + 135);
    text("No bubble = no comms", x + 22, y + 155);

    text("Bubble colour = reaction to my gender:", x, y + 180);
    drawReactionSwatch(x, y + 200, color(240, 246, 255), "none");
    drawReactionSwatch(x + 58, y + 200, color(255, 200, 110), "neutral");
    drawReactionSwatch(x + 128, y + 200, color(130, 230, 140), "positive");
    drawReactionSwatch(x + 204, y + 200, color(255, 110, 110), "negative");
  }


  // One line per genre: its note, its name, how many matches, and my average mood change.
  void drawMusic(int x, int y) {
    drawHeading("MUSIC  (note in the corner)", x, y);
    fill(150, 170, 210);
    text("games   mood change", x + 112, y + 20);

    for (int i = 0; i < music.genreNames.length; i++) {
      String genre = music.genreNames[i];
      int rowY = y + 40 + i * 19;

      music.drawNote(x + 6, rowY + 9, genre, 1);
      fill(205, 218, 240);
      text(genre, x + 22, rowY);
      text(summary.gamesWith(genre), x + 122, rowY);
      text(signed(summary.moodChangeWith(genre)), x + 166, rowY);
    }

    int noneY = y + 40 + music.genreNames.length * 19;
    fill(205, 218, 240);
    text("No music", x + 22, noneY);
    text(summary.gamesWith("None"), x + 122, noneY);
    text(signed(summary.moodChangeWith("None")), x + 166, noneY);
  }


  void drawSocial(int x, int y) {
    drawHeading("TEAM COMMS", x, y);
    fill(205, 218, 240);
    text("Voice " + summary.commsCount("Voice") + "   Text " + summary.commsCount("Text")
      + "   None " + summary.commsCount("None"), x, y + 22);

    drawHeading("GENDER REACTIONS", x, y + 52);
    fill(205, 218, 240);
    text("Positive " + summary.reactionCount("Positive") + "   Neutral " + summary.reactionCount("Neutral")
      + "   Negative " + summary.reactionCount("Negative"), x, y + 74);
    text("Not mentioned " + summary.reactionCount("Not mentioned"), x, y + 94);

    text("Average mood change: " + signed(summary.averageMoodChange()), x, y + 128);
  }


  // ---------- small helpers for the samples ----------

  void drawRingSample(float cx, float cy, color ringColour, float weight) {
    noFill();
    stroke(ringColour, 210);
    strokeWeight(weight);
    ellipse(cx, cy, 13, 13);
  }

  void drawBubbleSample(float cx, float cy, boolean filled, color bubbleColour) {
    stroke(bubbleColour, 230);
    strokeWeight(1.2);
    if (filled) {
      fill(bubbleColour, 230);
    } else {
      noFill();
    }
    ellipse(cx, cy, 12, 8);
    triangle(cx - 3, cy + 3, cx - 5, cy + 7, cx, cy + 3.5);
  }

  void drawReactionSwatch(int x, int y, color swatch, String label) {
    noStroke();
    fill(swatch);
    ellipse(x + 5, y + 7, 9, 9);
    fill(205, 218, 240);
    text(label, x + 13, y);
  }

  // Formats a number with a plus sign when positive, e.g. +0.4 or -1.2
  String signed(float value) {
    String sign = value > 0 ? "+" : "";
    return sign + nf(value, 0, 1);
  }
}


