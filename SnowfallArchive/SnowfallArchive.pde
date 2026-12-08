/*
  SNOWFALL ARCHIVE
  Dear Data 100, Creative Coding Part 2
  Syeda Fatima Kaazmi

  My question: how do music, performance and my social interactions
  shape my experience of playing Valorant as a woman?

  My last 100 Valorant Swiftplay matches (24 Sep to 25 Nov 2026).
  Every match becomes one Snowflake object, so the sketch shows 100 data items.

  Two data files, joined by match number:
    snowflakes.csv   game stats from my tracker.gg match history
    personal.csv     my own log: music, mood before and after, team comms,
                     and how teammates reacted to me being a girl

  Each class has its own tab:
    Snowflake      one match, drawn as a snowflake
    AgentPalette   which colour each agent gets
    MusicKey       which colour each music genre gets, and the note symbol
    MatchSummary   totals across all 100 matches
    Legend         the key panel on the right
    Tooltip        the stats box shown when hovering a flake
    NightSky       the background gradient and falling snow
    SnowParticle   one falling background snow dot

  Controls:
    hover   see a match's stats
    S       sort by combat score / back to date order
    M       sort by mood change / back to date order
    V       reverse the order
    R       show wins only / show all
*/


// ---------- layout ----------

final int MATCH_COUNT = 100;    // the Dear Data 100 target
final int GRID_COLUMNS = 10;    // 10 x 10 grid of flakes
final int GRID_LEFT = 60;       // x of the grid's left edge
final int GRID_TOP = 100;       // y of the grid's top edge
final int CELL = 62;            // width and height of one grid cell


// ---------- sort modes ----------

final int BY_DATE = 0;
final int BY_SCORE = 1;
final int BY_MOOD = 2;


// ---------- data and objects ----------

Table matchTable;                              // game stats, from snowflakes.csv
Table personalTable;                           // my own log, from personal.csv
Snowflake[] flakes = new Snowflake[MATCH_COUNT];

AgentPalette palette;
MusicKey music;
MatchSummary summary;
Legend legend;
Tooltip tooltip;
NightSky sky;


// ---------- view settings changed by the keyboard ----------

int sortMode = BY_DATE;
boolean winsOnly = false;       // true = fade out every match that wasn't a win
boolean reversed = false;       // true = flip the order so the grid reads backwards


// ---------- fonts ----------

PFont bodyFont;
PFont titleFont;


void setup() {
  size(1360, 800);
  pixelDensity(displayDensity());
  smooth(8);

  bodyFont = createFont("SansSerif", 12);
  titleFont = createFont("SansSerif.bold", 26);

  palette = new AgentPalette();
  music = new MusicKey();
  loadMatches();

  summary = new MatchSummary(flakes);
  legend = new Legend(GRID_LEFT + CELL * GRID_COLUMNS + 36, GRID_TOP);
  tooltip = new Tooltip();
  sky = new NightSky(160);

  arrangeFlakes();
}


// Reads both CSVs and turns each match into a Snowflake object.
// Row i of personal.csv belongs to row i of snowflakes.csv (same match number).
void loadMatches() {
  matchTable = loadTable("snowflakes.csv", "header");
  personalTable = loadTable("personal.csv", "header");

  if (matchTable == null || matchTable.getRowCount() < MATCH_COUNT) {
    println("snowflakes.csv is missing or has fewer than " + MATCH_COUNT + " rows. Check the data folder.");
    exit();
    return;
  }
  if (personalTable == null || personalTable.getRowCount() < MATCH_COUNT) {
    println("personal.csv is missing or has fewer than " + MATCH_COUNT + " rows. Check the data folder.");
    exit();
    return;
  }

  for (int i = 0; i < MATCH_COUNT; i++) {
    flakes[i] = new Snowflake(matchTable.getRow(i), i);
    flakes[i].readPersonal(personalTable.getRow(i));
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
  drawPlaceholderNote();

  // The tooltip is drawn last so it sits on top of everything else.
  if (hoveredFlake != null) {
    tooltip.display(hoveredFlake);
  }
}


void drawHeader() {
  textFont(titleFont);
  textAlign(LEFT, BASELINE);
  fill(240, 246, 255);
  text("Snowfall: 100 matches, my music and my mood", GRID_LEFT, 52);

  String orderText;
  if (sortMode == BY_SCORE) {
    orderText = reversed ? "sorted by combat score, lowest first" : "sorted by combat score, highest first";
  } else if (sortMode == BY_MOOD) {
    orderText = reversed ? "sorted by mood change, biggest drop first" : "sorted by mood change, biggest lift first";
  } else {
    orderText = reversed ? "newest match first" : "in the order I played them, left to right, top to bottom";
  }

  textFont(bodyFont);
  fill(180, 200, 235);
  text("One snowflake per match, " + orderText + ".  Hover a flake for its stats.", GRID_LEFT, 78);
}


// While any row of personal.csv is still marked "placeholder",
// a note under the grid says so. It disappears once every row is real.
void drawPlaceholderNote() {
  if (summary.placeholderRows == 0) {
    return;
  }
  textFont(bodyFont);
  textAlign(LEFT, BASELINE);
  fill(255, 190, 120);
  text("Note: music, mood and comms are placeholder values in " + summary.placeholderRows
    + " of 100 matches, to be replaced with my real log.", GRID_LEFT, GRID_TOP + CELL * 10 + 30);
}


// Gives every flake a grid position to drift towards.
// A sorted copy of the array is used, so the original date order is never lost.
// If reversed is on, that copy is flipped end to end before the cells are handed out.
void arrangeFlakes() {
  Snowflake[] ordered = flakes.clone();

  if (sortMode == BY_SCORE) {
    java.util.Arrays.sort(ordered, new java.util.Comparator<Snowflake>() {
      public int compare(Snowflake first, Snowflake second) {
        return second.acs - first.acs;
      }
    });
  } else if (sortMode == BY_MOOD) {
    java.util.Arrays.sort(ordered, new java.util.Comparator<Snowflake>() {
      public int compare(Snowflake first, Snowflake second) {
        return second.moodChange() - first.moodChange();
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


// Pressing the same sort key twice goes back to date order.
void keyPressed() {
  if (key == 's' || key == 'S') {
    sortMode = (sortMode == BY_SCORE) ? BY_DATE : BY_SCORE;
    arrangeFlakes();
  }

  if (key == 'm' || key == 'M') {
    sortMode = (sortMode == BY_MOOD) ? BY_DATE : BY_MOOD;
    arrangeFlakes();
  }

  if (key == 'v' || key == 'V') {
    reversed = !reversed;
    arrangeFlakes();
  }

  if (key == 'r' || key == 'R') {
    winsOnly = !winsOnly;
  }
}


