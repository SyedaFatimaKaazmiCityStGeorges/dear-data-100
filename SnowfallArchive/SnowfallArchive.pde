// DEAR DATA: 100 SNOWFLAKES
// My last 100 Valorant Swiftplay matches (24 Sep to 25 Nov 2026, tracker.gg),
// drawn as one Snowflake object per match.
// Syeda Fatima Kaazmi, Creative Coding Week 10 sketch check-in.
//
// Keys:  S = sort by date / by combat score    R = only show wins / show all

Table snowTable;
Snowflake[] flakes = new Snowflake[100];

float[] snowX = new float[160];
float[] snowY = new float[160];
float[] snowSpeed = new float[160];

boolean sortByScore = false;
boolean winsOnly = false;

final int GRID_LEFT = 70;
final int GRID_TOP = 100;
final int CELL = 72;

PFont bodyFont, titleFont;

void setup() {
  size(1160, 850);
  pixelDensity(displayDensity());
  smooth(8);
  bodyFont = createFont("SansSerif", 12);
  titleFont = createFont("SansSerif.bold", 26);

  snowTable = loadTable("snowflakes.csv", "header");
  for (int i = 0; i < flakes.length; i++) {
    flakes[i] = new Snowflake(snowTable.getRow(i), i);
  }
  placeFlakes();

  for (int i = 0; i < snowX.length; i++) {
    snowX[i] = random(width);
    snowY[i] = random(height);
    snowSpeed[i] = random(0.3, 1.4);
  }
}

void draw() {
  drawSky();
  drawHeader();

  Snowflake hovered = null;
  for (Snowflake flake : flakes) {
    flake.update();
    flake.display();
    if (flake.isUnderMouse()) hovered = flake;
  }

  drawKey();
  if (hovered != null) hovered.drawTooltip();
}

void drawSky() {
  for (int y = 0; y < height; y += 4) {
    stroke(lerpColor(color(10, 14, 38), color(34, 52, 96), y / (float) height));
    strokeWeight(4);
    line(0, y, width, y);
  }
  noStroke();
  fill(255, 70);
  for (int i = 0; i < snowX.length; i++) {
    snowY[i] += snowSpeed[i];
    snowX[i] += sin(frameCount * 0.01 + i) * 0.3;
    if (snowY[i] > height) {
      snowY[i] = -5;
      snowX[i] = random(width);
    }
    ellipse(snowX[i], snowY[i], snowSpeed[i] * 2.5, snowSpeed[i] * 2.5);
  }
}

void drawHeader() {
  fill(240, 246, 255);
  textFont(titleFont);
  textAlign(LEFT, BASELINE);
  text("Snowfall: my last 100 Valorant matches", GRID_LEFT, 52);
  textFont(bodyFont);
  fill(180, 200, 235);
  String order = sortByScore ? "sorted by combat score, highest first" : "in the order I played them, left to right, top to bottom";
  text("One snowflake per match, " + order + ".  Hover a flake for its stats.", GRID_LEFT, 78);
}

void placeFlakes() {
  Snowflake[] order = flakes.clone();
  if (sortByScore) {
    java.util.Arrays.sort(order, new java.util.Comparator<Snowflake>() {
      public int compare(Snowflake a, Snowflake b) {
        return b.acs - a.acs;
      }
    });
  }
  for (int i = 0; i < order.length; i++) {
    int col = i % 10;
    int row = i / 10;
    order[i].setTarget(GRID_LEFT + CELL / 2 + col * CELL, GRID_TOP + CELL / 2 + row * CELL);
  }
}

void keyPressed() {
  if (key == 's' || key == 'S') {
    sortByScore = !sortByScore;
    placeFlakes();
  }
  if (key == 'r' || key == 'R') {
    winsOnly = !winsOnly;
  }
}

color agentColour(String agent) {
  if (agent.equals("Reyna")) return color(196, 120, 255);
  if (agent.equals("Hush")) return color(110, 200, 255);
  if (agent.equals("Raze")) return color(255, 150, 70);
  if (agent.equals("Sage")) return color(90, 235, 205);
  if (agent.equals("Skye")) return color(140, 230, 110);
  if (agent.equals("Fade")) return color(120, 130, 230);
  if (agent.equals("Gekko")) return color(210, 255, 90);
  if (agent.equals("Miks")) return color(255, 130, 190);
  return color(220, 225, 240);
}

void drawKey() {
  int left = GRID_LEFT + CELL * 10 + 40;
  int top = GRID_TOP;
  int panelWidth = width - left - 30;

  noStroke();
  fill(8, 12, 30, 170);
  rect(left - 16, top - 10, panelWidth + 16, CELL * 10 + 10, 6);

  textFont(bodyFont);
  textAlign(LEFT, TOP);
  fill(240, 246, 255);
  text("HOW TO READ A FLAKE", left, top);

  String[] lines = {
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
  fill(205, 218, 240);
  for (int i = 0; i < lines.length; i++) {
    text(lines[i], left, top + 28 + i * 20);
  }

  int agentTop = top + 290;
  fill(240, 246, 255);
  text("AGENTS", left, agentTop);
  String[] agents = {"Reyna", "Hush", "Raze", "Sage", "Skye", "Fade", "Gekko", "Miks"};
  for (int i = 0; i < agents.length; i++) {
    fill(agentColour(agents[i]));
    ellipse(left + 7, agentTop + 32 + i * 20, 11, 11);
    fill(205, 218, 240);
    text(agents[i] + "  (" + countAgent(agents[i]) + ")", left + 20, agentTop + 25 + i * 20);
  }

  int statsTop = agentTop + 200;
  int wins = 0, losses = 0, draws = 0, kills = 0, deaths = 0;
  for (Snowflake flake : flakes) {
    if (flake.result.equals("Win")) wins++;
    else if (flake.result.equals("Loss")) losses++;
    else draws++;
    kills += flake.kills;
    deaths += flake.deaths;
  }
  fill(240, 246, 255);
  text("ALL 100 MATCHES", left, statsTop);
  fill(205, 218, 240);
  text(wins + " wins, " + losses + " losses, " + draws + " draws", left, statsTop + 24);
  text(kills + " kills, " + deaths + " deaths", left, statsTop + 44);

  fill(150, 170, 210);
  text("S  sort by date / score", left, statsTop + 90);
  text("R  " + (winsOnly ? "show all matches" : "show wins only"), left, statsTop + 110);
}

int countAgent(String agent) {
  int total = 0;
  for (Snowflake flake : flakes) {
    if (flake.agent.equals(agent)) total++;
  }
  return total;
}


class Snowflake {
  int matchNumber, placementRank;
  String date, map, agent, placement, result, badges;
  int kills, deaths, assists, ddDelta, hsPercent, acs, teamScore, enemyScore;

  float x, y, targetX, targetY;
  float radius, angle, spinSpeed;
  color tint;
  boolean special;

  Snowflake(TableRow row, int index) {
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
    badges = row.getString("badges");
    if (badges == null) badges = "";

    placementRank = placement.equals("MVP") ? 1 : int(placement);
    special = badges.contains("Clutch") || badges.contains("4k") || badges.contains("Ace");

    tint = agentColour(agent);
    radius = map(constrain(acs, 0, 380), 0, 380, 8, 30);
    spinSpeed = constrain(ddDelta, -150, 150) * 0.00015;
    angle = random(TWO_PI);

    x = GRID_LEFT + CELL * 5;
    y = -60 - index * 6;
  }

  void setTarget(float tx, float ty) {
    targetX = tx;
    targetY = ty;
  }

  void update() {
    x = lerp(x, targetX, 0.06);
    y = lerp(y, targetY, 0.06);
    angle += spinSpeed;
  }

  boolean isHidden() {
    return winsOnly && !result.equals("Win");
  }

  boolean isUnderMouse() {
    return !isHidden() && dist(mouseX, mouseY, x, y) < max(radius, 16);
  }

  void display() {
    pushMatrix();
    translate(x, y);
    float fade = isHidden() ? 0.12 : 1;

    if (isUnderMouse()) {
      noFill();
      stroke(255, 160);
      strokeWeight(1);
      ellipse(0, 0, CELL - 6, CELL - 6);
    }

    if (result.equals("Win")) {
      noStroke();
      for (int ring = 3; ring > 0; ring--) {
        fill(tint, 26 * fade);
        ellipse(0, 0, radius * (1.1 + ring * 0.12) * 2, radius * (1.1 + ring * 0.12) * 2);
      }
    } else if (result.equals("Draw")) {
      stroke(255, 150 * fade);
      strokeWeight(1);
      for (int d = 0; d < 16; d++) {
        float a = TWO_PI * d / 16;
        float r = radius + 6;
        line(cos(a) * r, sin(a) * r, cos(a + 0.2) * r, sin(a + 0.2) * r);
      }
    }

    rotate(angle);
    drawArms(fade);
    drawDeathRing(fade);
    drawCentre(fade);
    popMatrix();

    if (special && !isHidden()) drawSparkle();
  }

  void drawArms(float fade) {
    stroke(tint, 235 * fade);
    strokeCap(ROUND);
    int twigs = min(assists, 3);
    for (int arm = 0; arm < kills; arm++) {
      float a = TWO_PI * arm / kills;
      pushMatrix();
      rotate(a);
      strokeWeight(1.8);
      line(0, 0, radius, 0);
      strokeWeight(1.1);
      for (int t = 1; t <= twigs; t++) {
        float along = radius * (0.35 + t * 0.17);
        float twigLength = radius * 0.22;
        line(along, 0, along + twigLength * 0.7, -twigLength);
        line(along, 0, along + twigLength * 0.7, twigLength);
      }
      popMatrix();
    }
  }

  void drawDeathRing(float fade) {
    noFill();
    stroke(255, 200 * fade);
    strokeWeight(1);
    float ringRadius = max(radius * 0.38, 6);
    for (int d = 0; d < deaths; d++) {
      float a = TWO_PI * d / max(deaths, 1);
      ellipse(cos(a) * ringRadius, sin(a) * ringRadius, 3, 3);
    }
  }

  void drawCentre(float fade) {
    noStroke();
    if (placementRank <= 3) {
      fill(255, 205, 80, 255 * fade);
      ellipse(0, 0, 9, 9);
    } else {
      fill(240, 246, 255, 230 * fade);
      ellipse(0, 0, 5, 5);
    }
  }

  void drawSparkle() {
    float glint = 3 + 2 * sin(frameCount * 0.12 + matchNumber);
    float sx = x + radius * 0.8;
    float sy = y - radius * 0.8;
    stroke(255, 245, 190);
    strokeWeight(1.4);
    line(sx - glint, sy, sx + glint, sy);
    line(sx, sy - glint, sx, sy + glint);
  }

  void drawTooltip() {
    String[] info = {
      "Match " + matchNumber + "   " + date,
      result + " " + teamScore + "-" + enemyScore + " on " + map,
      "Agent: " + agent + "   Placement: " + placement,
      "K / D / A: " + kills + " / " + deaths + " / " + assists,
      "ACS " + acs + "   HS " + hsPercent + "%   DD " + (ddDelta > 0 ? "+" : "") + ddDelta,
      badges.length() > 0 ? badges : "No badges"
    };
    textFont(bodyFont);
    float boxWidth = 0;
    for (String entry : info) boxWidth = max(boxWidth, textWidth(entry));
    boxWidth += 20;
    float boxHeight = info.length * 18 + 12;
    float bx = constrain(mouseX + 16, 5, width - boxWidth - 5);
    float by = constrain(mouseY + 16, 5, height - boxHeight - 5);

    noStroke();
    fill(6, 10, 26, 235);
    rect(bx, by, boxWidth, boxHeight, 5);
    fill(tint);
    rect(bx, by, 4, boxHeight, 5, 0, 0, 5);
    textAlign(LEFT, TOP);
    for (int i = 0; i < info.length; i++) {
      fill(i == 0 ? color(255) : color(205, 218, 240));
      text(info[i], bx + 12, by + 7 + i * 18);
    }
  }
}
