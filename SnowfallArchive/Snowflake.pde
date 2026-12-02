/*
  Snowflake
  One object = one Valorant match.
  It stores the match's stats from the CSV and turns them into a crystal:

    agent       -> colour (from AgentPalette)
    acs         -> size
    kills       -> number of arms
    assists     -> twigs on each arm (up to 3)
    deaths      -> dots in the middle ring
    result      -> glowing halo for a win, dashed ring for a draw
    placement   -> gold centre for top 3 or MVP
    badges      -> sparkle for a clutch, 4k or ace
    ddDelta     -> spin speed and direction
*/

class Snowflake {

  // ---------- match stats from the CSV ----------
  int matchNumber;
  String date;
  String map;
  String agent;
  String placement;
  String result;
  String badges;
  int teamScore;
  int enemyScore;
  int kills;
  int deaths;
  int assists;
  int ddDelta;
  int hsPercent;
  int acs;

  // ---------- values worked out from the stats ----------
  int placementRank;       // MVP counts as 1
  boolean highlightGame;   // true if the match had a clutch, 4k or ace
  color tint;              // agent colour
  float radius;            // arm length, from ACS
  float spinSpeed;         // radians per frame, from damage delta

  // ---------- movement ----------
  float x;
  float y;
  float targetX;
  float targetY;
  float angle;


  Snowflake(TableRow row, int index) {
    readStats(row);
    workOutLook();

    // Every flake starts above the window and drifts down into its cell.
    x = GRID_LEFT + CELL * 5;
    y = -60 - index * 6;
    angle = random(TWO_PI);
  }


  // Copies one CSV row into this object's fields.
  void readStats(TableRow row) {
    matchNumber = row.getInt("match");
    date = row.getString("date");
    map = row.getString("map");
    agent = row.getString("agent");
    placement = row.getString("placement");
    result = row.getString("result");
    teamScore = row.getInt("teamScore");
    enemyScore = row.getInt("enemyScore");
    kills = row.getInt("kills");
    deaths = row.getInt("deaths");
    assists = row.getInt("assists");
    ddDelta = row.getInt("ddDelta");
    hsPercent = row.getInt("hsPercent");
    acs = row.getInt("acs");

    // An empty badges cell can come back as null, so swap it for an empty string.
    badges = row.getString("badges");
    if (badges == null) {
      badges = "";
    }
  }


  // Turns the raw stats into the values used for drawing.
  void workOutLook() {
    if (placement.equals("MVP")) {
      placementRank = 1;
    } else {
      placementRank = int(placement);
    }

    highlightGame = badges.contains("Clutch") || badges.contains("4k") || badges.contains("Ace");

    tint = palette.colourFor(agent);

    // ACS 0 to 380 maps to an arm length of 8 to 30 pixels.
    radius = map(constrain(acs, 0, 380), 0, 380, 8, 30);

    // Positive damage delta spins clockwise, negative spins anticlockwise.
    spinSpeed = constrain(ddDelta, -150, 150) * 0.00015;
  }


  // ---------- simple questions other classes can ask ----------

  boolean isWin() {
    return result.equals("Win");
  }

  boolean isDraw() {
    return result.equals("Draw");
  }

  boolean isTopThree() {
    return placementRank <= 3;
  }

  // A flake is hidden when "wins only" is on and this match wasn't a win.
  boolean isHidden() {
    return winsOnly && !isWin();
  }

  boolean isUnderMouse() {
    float hoverDistance = max(radius, 16);
    return !isHidden() && dist(mouseX, mouseY, x, y) < hoverDistance;
  }


  // ---------- movement ----------

  void setTarget(float newX, float newY) {
    targetX = newX;
    targetY = newY;
  }

  // Eases 6% of the way to the target each frame, which gives a soft glide.
  void update() {
    x = lerp(x, targetX, 0.06);
    y = lerp(y, targetY, 0.06);
    angle += spinSpeed;
  }


  // ---------- drawing ----------

  void display() {
    // Hidden flakes are still drawn, just very faint, so the grid keeps its shape.
    float opacity = isHidden() ? 0.12 : 1;

    pushMatrix();
    translate(x, y);

    if (isUnderMouse()) {
      drawHoverRing();
    }
    if (isWin()) {
      drawWinHalo(opacity);
    } else if (isDraw()) {
      drawDrawRing(opacity);
    }

    // Only the crystal itself spins, the halo and rings stay still.
    rotate(angle);
    drawArms(opacity);
    drawDeathDots(opacity);
    drawCentre(opacity);
    popMatrix();

    if (highlightGame && !isHidden()) {
      drawSparkle();
    }
  }


  void drawHoverRing() {
    noFill();
    stroke(255, 160);
    strokeWeight(1);
    ellipse(0, 0, CELL - 6, CELL - 6);
  }


  // Three soft circles stacked on top of each other make the glow.
  void drawWinHalo(float opacity) {
    noStroke();
    for (int layer = 3; layer > 0; layer--) {
      float haloSize = radius * (1.1 + layer * 0.12) * 2;
      fill(tint, 26 * opacity);
      ellipse(0, 0, haloSize, haloSize);
    }
  }


  // 16 short dashes around the flake.
  void drawDrawRing(float opacity) {
    stroke(255, 150 * opacity);
    strokeWeight(1);
    float ringRadius = radius + 6;
    for (int dash = 0; dash < 16; dash++) {
      float start = TWO_PI * dash / 16;
      float end = start + 0.2;
      line(cos(start) * ringRadius, sin(start) * ringRadius,
           cos(end) * ringRadius, sin(end) * ringRadius);
    }
  }


  // One arm per kill, spaced evenly. Each assist adds a pair of twigs to every arm.
  // A match with 0 kills has no arms, just the centre and death dots.
  void drawArms(float opacity) {
    stroke(tint, 235 * opacity);
    strokeCap(ROUND);
    int twigPairs = min(assists, 3);

    for (int arm = 0; arm < kills; arm++) {
      pushMatrix();
      rotate(TWO_PI * arm / kills);

      strokeWeight(1.8);
      line(0, 0, radius, 0);

      strokeWeight(1.1);
      for (int twig = 1; twig <= twigPairs; twig++) {
        float twigStart = radius * (0.35 + twig * 0.17);
        float twigLength = radius * 0.22;
        line(twigStart, 0, twigStart + twigLength * 0.7, -twigLength);
        line(twigStart, 0, twigStart + twigLength * 0.7, twigLength);
      }

      popMatrix();
    }
  }


  // One small hollow dot per death, in a ring around the centre.
  void drawDeathDots(float opacity) {
    noFill();
    stroke(255, 200 * opacity);
    strokeWeight(1);
    float ringRadius = max(radius * 0.38, 6);

    for (int death = 0; death < deaths; death++) {
      float dotAngle = TWO_PI * death / deaths;
      ellipse(cos(dotAngle) * ringRadius, sin(dotAngle) * ringRadius, 3, 3);
    }
  }


  // Gold centre for top 3 or MVP, small white centre otherwise.
  void drawCentre(float opacity) {
    noStroke();
    if (isTopThree()) {
      fill(255, 205, 80, 255 * opacity);
      ellipse(0, 0, 9, 9);
    } else {
      fill(240, 246, 255, 230 * opacity);
      ellipse(0, 0, 5, 5);
    }
  }


  // A twinkling cross at the top right of the flake.
  // The sin() wave makes it grow and shrink, and matchNumber offsets each one
  // so they don't all twinkle at the same moment.
  void drawSparkle() {
    float glint = 3 + 2 * sin(frameCount * 0.12 + matchNumber);
    float sparkleX = x + radius * 0.8;
    float sparkleY = y - radius * 0.8;

    stroke(255, 245, 190);
    strokeWeight(1.4);
    line(sparkleX - glint, sparkleY, sparkleX + glint, sparkleY);
    line(sparkleX, sparkleY - glint, sparkleX, sparkleY + glint);
  }


  // The lines of text the Tooltip shows for this match.
  String[] describe() {
    String sign = ddDelta > 0 ? "+" : "";
    String badgeText = badges.length() > 0 ? badges : "No badges";

    String[] lines = {
      "Match " + matchNumber + "   " + date,
      result + " " + teamScore + "-" + enemyScore + " on " + map,
      "Agent: " + agent + "   Placement: " + placement,
      "K / D / A: " + kills + " / " + deaths + " / " + assists,
      "ACS " + acs + "   HS " + hsPercent + "%   DD " + sign + ddDelta,
      badgeText
    };
    return lines;
  }
}


