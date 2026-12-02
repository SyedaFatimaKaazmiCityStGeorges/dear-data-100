# Snowfall Archive: Dear Data 100

IN1007 Creative Coding, Part 2 sketch check-in. Syeda Fatima Kaazmi.

My last **100 Valorant Swiftplay matches** (24 Sep to 25 Nov 2026, from my tracker.gg match history), drawn as **100 snowflakes**. One match = one snowflake object.

![Snowfall Archive screenshot](docs/screenshot.png)


## Run it

1. Open `SnowfallArchive/SnowfallArchive.pde` in Processing 4.
2. Press Run.

Keep the `data` folder inside `SnowfallArchive`, because the sketch loads `snowflakes.csv` from it. Every `.pde` file in the folder opens as its own tab and they all run together.

| Control | What it does |
|---|---|
| Hover | Shows that match's stats |
| S | Sort by date / by combat score |
| R | Show wins only / show all |
| V | Reverse the order |


## How to read a snowflake

| On the snowflake | Data |
|---|---|
| Colour | Agent I played |
| Size | Combat score (ACS) |
| Arms | Kills, one arm per kill |
| Twigs on each arm | Assists |
| Dots in the middle ring | Deaths |
| Glowing halo | Win |
| Dashed ring | Draw |
| Gold centre | Top 3 or MVP |
| Sparkle | Clutch, 4k or ace |
| Spin | Damage delta: clockwise = dealt more than I took |

Full column list: [docs/DATA_DICTIONARY.md](docs/DATA_DICTIONARY.md)


## Code: classes and objects

`setup()` reads `snowflakes.csv` and creates **100 `Snowflake` objects**, one per row. Each frame, `draw()` calls `update()` and `display()` on every one.

| Tab | Class | Job |
|---|---|---|
| `SnowfallArchive.pde` | main | Loads the data, creates the objects, runs `draw()`, handles keys |
| `Snowflake.pde` | `Snowflake` | One match: stores its stats, works out size, colour and spin, moves and draws itself |
| `AgentPalette.pde` | `AgentPalette` | One colour per agent, shared by the flakes and the key |
| `MatchSummary.pde` | `MatchSummary` | Totals across all 100 matches |
| `Legend.pde` | `Legend` | The key panel on the right |
| `Tooltip.pde` | `Tooltip` | The stats box when hovering |
| `NightSky.pde` | `NightSky` | Background gradient, owns the falling snow |
| `SnowParticle.pde` | `SnowParticle` | One background snow dot (decoration only) |

Methods that return a value: `MatchSummary.winRate()`, `killDeathRatio()`, `averageAcs()`, `Snowflake.isWin()`, `Snowflake.describe()`, `AgentPalette.colourFor()`.


## Marking criteria

| Criterion | Where it's shown |
|---|---|
| Engagement | Sketch runs in Processing 4, matches the Moodle submission |
| Data | Exactly 100 matches in `snowflakes.csv`, 100 snowflakes on screen, every one hoverable |
| Creativity | Snowflake encoding explained with SCAMPER and ESCAPE in [docs/SCAMPER_ESCAPE.md](docs/SCAMPER_ESCAPE.md) |
| Coding | `Snowflake` class with 100 objects, plus 6 supporting classes |


## Check-in talking points (5 minutes)

1. **Data:** "This is my last 100 Valorant matches from tracker.gg. Each snowflake is one match."
2. **Read one flake:** hover a big glowing one and read it out, for example: "Purple is Reyna, it's big because my combat score was high, it has 8 arms for 8 kills, and it glows because we won."
3. **Code:** open the `Snowflake` tab. "Each row of the CSV becomes a Snowflake object. It stores the stats and draws itself, and `draw()` loops through all 100."
4. **Creativity, SCAMPER:**
   - *Substitute:* snowflakes instead of a chart
   - *Combine:* 10 pieces of data in one shape
   - *Adapt:* Dear Data's hand-drawn symbols, built from numbers in code
   - *Modify:* magnify good games, minify bad ones
   - *Put to another use:* a winter symbol for gaming data
   - *Eliminate:* no axes, details only on hover
   - *Rearrange / Reverse:* press S, R and V live
5. **What it shows:** 40 wins, 57 losses, 3 draws, mostly Reyna. Press S to show the best games at the top.


## Repository layout

```
SnowfallArchive/        final Part 2 sketch (the one to mark)
  data/snowflakes.csv   the 100 matches
  *.pde                 one tab per class
docs/
  screenshot.png
  DATA_DICTIONARY.md    every column, Part 1 and Part 2
  SCAMPER_ESCAPE.md     creative decisions
part1/                  Part 1 sketch, data and planning notes
```
