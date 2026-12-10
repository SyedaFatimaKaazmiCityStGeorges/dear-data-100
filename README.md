# Snowfall Archive: Dear Data 100

IN1007 Creative Coding, Part 2 sketch check-in. Syeda Fatima Kaazmi.

**My question:** how do music, performance and my social interactions shape my experience of playing Valorant as a woman?

The sketch shows my last 100 Valorant Swiftplay matches (24 Sep to 25 Nov 2026). Each match is one snowflake, made from a `Snowflake` class, so there are 100 snowflake objects on screen.

![Snowfall Archive screenshot](docs/snowfall-v2.png)

## Run it

1. Open `SnowfallArchive/SnowfallArchive.pde` in Processing 4.
2. Press Run.

Keep the `data` folder inside `SnowfallArchive`. Every `.pde` file in the folder opens as a tab, and they all run together.

| Control | What it does |
|---|---|
| Hover | Shows that match's stats, music, mood and comms |
| S | Sort by combat score / back to date order |
| M | Sort by mood change / back to date order |
| V | Reverse the order |
| R | Show wins only / show all |

## The data

| File | What's in it |
|---|---|
| `data/snowflakes.csv` | Game stats from my tracker.gg match history |
| `data/personal.csv` | My own log for each match: music genre, mood before and after (1 to 5), team comms, and how teammates reacted to my gender |

Row 1 of `personal.csv` goes with match 1 in `snowflakes.csv`, and so on.

**Note:** `personal.csv` currently holds placeholder values, marked `placeholder` in its `source` column, while I collect my real log. The sketch shows an orange note under the grid until every row is real.

## How to read a snowflake

**The game**

| On the snowflake | Data |
|---|---|
| Colour | Agent I played |
| Size | Combat score (ACS) |
| Arms | Kills (one per kill) |
| Twigs on each arm | Assists |
| Dots in the middle | Deaths |
| Glowing halo | Win |
| Dashed ring | Draw |
| Gold centre | Top 3 or MVP |
| Sparkle | Clutch, 4k or ace |
| Spin | Damage delta: clockwise = more damage dealt than taken |

**Me**

| On the snowflake | Data |
|---|---|
| Ring colour | Mood change: pink = up, blue = down, grey = same |
| Ring thickness | How big the mood change was |
| Music note (bottom corner) | Music genre playing, coloured by genre. No note = no music |
| Speech bubble (top corner) | Comms: filled = voice, outline = text, none = no comms |
| Bubble colour | Reaction to my gender: white = not mentioned, amber = neutral, green = positive, red = negative |

The key on the right also shows my average mood change for each music genre, how often I used comms, and how often each gender reaction happened.

Full column list: [docs/DATA_DICTIONARY.md](docs/DATA_DICTIONARY.md)

## Classes

| Tab | Class | Job |
|---|---|---|
| `SnowfallArchive.pde` | main tab | Loads both CSVs, creates the objects, runs `draw()`, handles keys |
| `Snowflake.pde` | `Snowflake` | One match: stores its stats and my log, works out its look, moves and draws itself |
| `AgentPalette.pde` | `AgentPalette` | Colour for each agent |
| `MusicKey.pde` | `MusicKey` | Colour for each music genre, and draws the music note |
| `MatchSummary.pde` | `MatchSummary` | Totals: win rate, K/D, mood change by genre, comms and reaction counts |
| `Legend.pde` | `Legend` | The two-column key panel |
| `Tooltip.pde` | `Tooltip` | Stats box when hovering a flake |
| `NightSky.pde` | `NightSky` | Background gradient, owns the falling snow |
| `SnowParticle.pde` | `SnowParticle` | One background snow dot (decoration only) |

Methods that return a value include `winRate()`, `killDeathRatio()`, `moodChangeWith(genre)`, `reactionCount(reaction)`, `moodChange()` and `isWin()`.

## Creativity

My SCAMPER and ESCAPE decisions are in [docs/SCAMPER_ESCAPE.md](docs/SCAMPER_ESCAPE.md).


Use of ai to explain/debug problems I was unsure of even after doing research.
