# Snowfall Archive: Dear Data 100

IN1007 Creative Coding, Part 2 sketch check-in. Syeda Fatima Kaazmi.

My last 100 Valorant Swiftplay matches (from my tracker.gg match history) were selected as 100 snowflakes. One match = one snowflake object.

![Snowfall Archive screenshot](docs/screenshot.png)


## Run it

Open the SnowfallArchive/SnowfallArchive.pde file in Processing 4.Open the SnowfallArchive/SnowfallArchive.pde file in Processing 4.
2. Press Run.

The sketch reads the file `snowflakes.csv` from the file folder `data` inside of the folder `SnowfallArchive`. All of the .pde files in the folder will open as tabs and all of them will run.

Control | What it does |
|---|---|
Hover | Displays stats of the matched show.
S | Sort by date / by combat score |
R | Display only the wins / display all wins |
V | Reverse the order |


Snowflakes are the most beautiful of all, and this is how to read them.

Data | On the snowflake |
|---|---|
Colour | Agent I played |
Size | Combat score (ACS) |
Arms – Kills (one per kill) |
Twigs on each arm, assists |
Deaths | Dots in the middle ring |
| Glowing halo | Win |
| Dashed ring | Draw |
Silver centre | Top 2 or Silver MVP |
Sparkle | Clutch, 4k or ace |
Spin | Damage delta: clockwise = more damage than taken |

Full column list: docs/DATA_DICTIONARY.md


Class and Object Based Programming.Classes and Objects Based Programming.

The `setup()` function reads the file `snowflakes.csv` and generates 100 objects of type `Snowflake`, one for each line of the file. All of the frames call update() and display() on every one of them in draw().

| Tab | Class | Job |
|---|---|---|
SnowfallArchive.pde main Loads the data, creates the objects, runs draw(), handles keys |
One match: Stores its stats, computes size, colour and spin, moves and draws itself | `Snowflake.pde` | `Snowflake` |
AgentPalette.pde AgentPalette One colour per agent, shared by the flakes and the key |
MatchSummary.pde | MatchSummary | Overall statistics for the 100 matches |
The key panel on the right | `Legend.pde` | `Legend` |
Tooltip.pde | Tooltip | The statistics box when hovering |
Owns the falling snow, background gradient, `NightSky.pde`, `NightSky` |
SnowParticle.pde | SnowParticle | One background snow dot (decoration only) |

Methods which return a value: `MatchSummary.winRate()`, `killDeathRatio()`, `averageAcs()`, `Snowflake.isWin()`, `Snowflake.describe()`, `AgentPalette.colourFor()`.


## Marking criteria

Criterion | Where it is shown |
|---|---|
Engagement | Sketch runs in Processing 4, matches the Moodle submission |
Data | 100 matches in snowflakes.csv; 100 snowflakes on screen; all snowflakes are hoverable |
Creativity | SCAMPER and ESCAPE explained in terms of Snowflake encoding in [docs/SCAMPER_ESCAPE.md](docs/SCAMPER_ESCAPE.md) |
Coding: `Snowflake` class (100 objects) and 6 support classes |


Talking points to discuss during the check-in process (5 minutes)

Data: This is my last 100 Valorant matches from tracker.gg. Each snowflake is one match.
Read one flake: hover a large glowing one and read it out loud, e.g. Purple is Reyna, it's big because my combat score was high, it has 8 arms for 8 kills, and it glows because we won.
3. **Code:** click on the `Snowflake` tab. Every row in the CSV is a Snowflake object that stores the stats and draws itself, and the `draw()` loops through all 100.
4. **Creativity, SCAMPER:**
   - Use snowflakes to replace a chart.
   - Combine: 10 pieces of data in one shape
   Adapt: Dear Data's hand-drawn symbols, built from numbers in code
   - Modify: magnify good games, minify bad ones
   - *Put to another use* (a winter symbol for gaming data)
   Eliminate: no axes, details only on hover
   Rearrange / Reverse: press S, R and V live
5. **What it shows:** 40 wins, 57 losses, 3 draws, mostly Reyna. Press S to display the top games as the best.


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
