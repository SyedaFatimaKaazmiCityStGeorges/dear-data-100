# Snowfall Archive

Dear Data 100 sketch for Creative Coding, by Syeda Fatima Kaazmi.

My last 100 Valorant Swiftplay matches (24 Sep to 25 Nov 2026), taken from my tracker.gg match history, shown as a field of 100 snowflakes. Every match gets its own crystal, so no two look the same.

## Files

| File | What it is |
|---|---|
| `START_HERE.md` | How to run the sketch |
| `SnowfallArchive/SnowfallArchive.pde` | The Processing sketch |
| `SnowfallArchive/data/snowflakes.csv` | The 100 matches, one row each |
| `SNOWFLAKE_KEY.md` | What each column means and how it shapes a flake |
| `SCAMPER_SNOWFALL.md` | Creative choices explained with SCAMPER |

## Code

- `class Snowflake` holds one match and knows how to move, draw itself and show a tooltip.
- `setup()` reads `snowflakes.csv` and creates 100 `Snowflake` objects.
- `draw()` calls `update()` and `display()` on every object.
- `placeFlakes()` lays them out in a 10 by 10 grid, by date or by combat score.
