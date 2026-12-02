/*
  SNOWFALL ARCHIVE
  Dear Data 100, Creative Coding Part 2
  Syeda Fatima Kaazmi

  My last 100 Valorant Swiftplay matches (24 Sep to 25 Nov 2026),
  taken from my tracker.gg match history.
  Every match becomes one Snowflake object, so the sketch shows 100 data items.

  This main tab sets everything up and runs the draw loop.
  Each class has its own tab:
    Snowflake      one match, drawn as a snowflake
    AgentPalette   which colour each agent gets
    MatchSummary   totals across all 100 matches
    Legend         the key panel on the right
    Tooltip        the stats box shown when hovering a flake
    NightSky       the background gradient and falling snow
    SnowParticle   one falling background snow dot

  Controls:
    hover   see a match's stats
    S       sort by date / by combat score
    R       show wins only / show all
    V       reverse the order (newest first, or lowest score first)
*/


// ---------- layout ----------

final int MATCH_COUNT = 100;    // the Dear Data 100 target
final int GRID_COLUMNS = 10;    // 10 x 10 grid of flakes
final int GRID_LEFT = 70;       // x of the grid's left edge
final int GRID_TOP = 100;       // y of the grid's top edge
final int CELL = 72;            // width and height of one grid cell


// ---------- data and objects ----------

Table matchTable;                              // the rows from snowflakes.csv
Snowflake[] flakes = new Snowflake[MATCH_COUNT];

AgentPalette palette;
MatchSummary summary;
Legend legend;
Tooltip tooltip;
NightSky sky;


// ---------- view settings changed by the keyboard ----------

boolean sortByScore = false;    // false = date order, true = highest ACS first
boolean winsOnly = false;       // true = fade out every match that wasn't a win
boolean reversed = false;       // true = flip the order so the grid reads backwards


// ---------- fonts ----------

PFont bodyFont;
PFont titleFont;


void setup() {
  size(1160, 850);
  pixelDensity(displayDensity());
  smooth(8);

  bodyFont = createFont("SansSerif", 12);
  titleFont = createFont("SansSerif.bold", 26);

  palette = new AgentPalette();
  loadMatches();

  summary = new MatchSummary(flakes);
  legend = new Legend(GRID_LEFT + CELL * GRID_COLUMNS + 40, GRID_TOP);
  tooltip = new Tooltip();
  sky = new NightSky(160);

  arrangeFlakes();
}


// Reads the CSV and turns each row into a Snowflake object.
void loadMatches() {
  matchTable = loadTable("snowflakes.csv", "header");

  if (matchTable == null || matchTable.getRowCount() < MATCH_COUNT) {
    println("snowflakes.csv is missing or has fewer than " + MATCH_COUNT + " rows. Check the data folder.");
    exit();
    return;
  }

  for (int i = 0; i < MATCH_COUNT; i++) {
    flakes[i] = new Snowflake(matchTable.getRow(i), i);
  }
}


void draw() {
  sky.display();
  drawHeader();

  // Move and draw every flake, and remember which one the mouse is over.
  Snowflake hoveredFlake = null;
  for (Snowflake flake : flakes) {
    flake.update();
    flake.display();
    if (flake.isUnderMouse()) {
      hoveredFlake = flake;
    }
  }

  legend.display();

  // The tooltip is drawn last so it sits on top of everything else.
  if (hoveredFlake != null) {
    tooltip.display(hoveredFlake);
  }
}


void drawHeader() {
  textFont(titleFont);
  textAlign(LEFT, BASELINE);
  fill(240, 246, 255);
  text("Snowfall: my last 100 Valorant matches", GRID_LEFT, 52);

  String orderText;
  if (sortByScore && !reversed) {
    orderText = "sorted by combat score, highest first";
  } else if (sortByScore && reversed) {
    orderText = "sorted by combat score, lowest first";
  } else if (reversed) {
    orderText = "newest match first, left to right, top to bottom";
  } else {
    orderText = "in the order I played them, left to right, top to bottom";
  }

  textFont(bodyFont);
  fill(180, 200, 235);
  text("One snowflake per match, " + orderText + ".  Hover a flake for its stats.", GRID_LEFT, 78);
}


// Gives every flake a grid position to drift towards.
// In date order the flakes keep their CSV order.
// In score order a sorted copy of the array is used, so the original order is never lost.
// If reversed is on, that copy is flipped end to end before the cells are handed out.
void arrangeFlakes() {
  Snowflake[] ordered = flakes.clone();

  if (sortByScore) {
    java.util.Arrays.sort(ordered, new java.util.Comparator<Snowflake>() {
      public int compare(Snowflake first, Snowflake second) {
        return second.acs - first.acs;
      }
    });
  }

  if (reversed) {
    java.util.Collections.reverse(java.util.Arrays.asList(ordered));
  }

  for (int position = 0; position < ordered.length; position++) {
    int column = position % GRID_COLUMNS;
    int row = position / GRID_COLUMNS;
    float targetX = GRID_LEFT + CELL / 2 + column * CELL;
    float targetY = GRID_TOP + CELL / 2 + row * CELL;
    ordered[position].setTarget(targetX, targetY);
  }
}


void keyPressed() {
  if (key == 's' || key == 'S') {
    sortByScore = !sortByScore;
    arrangeFlakes();
  }

  if (key == 'r' || key == 'R') {
    winsOnly = !winsOnly;
  }

  if (key == 'v' || key == 'V') {
    reversed = !reversed;
    arrangeFlakes();
  }
}


