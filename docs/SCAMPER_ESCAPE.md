# SCAMPER and ESCAPE: Snowfall Archive

How my creative decisions fit the SCAMPER and ESCAPE models.

# SCAMPER

## Substitute
Dear Data swapped plain charts for hand-drawn symbols, so I swapped my match stats for snowflakes. A match becomes a crystal instead of a row in a table, and the falling snow replaces a plain chart background.

## Combine
One snowflake joins ten pieces of data in a single shape: agent, combat score, kills, deaths, assists, result, placement, badges, damage delta and position in time. I also combined the Dear Data postcard idea with a winter night scene.

## Adapt
Dear Data's symbols are drawn by hand. I adapted the idea for code, where the symbol is built straight from the numbers, so the CSV draws the picture. Real snowflakes are all six-sided, but I adapted the number of arms to match my kills, so the shape itself carries data.

## Modify (Magnify / Minify)
- **Magnify:** a high combat score grows a big crystal, and wins get a glowing halo so they stand out from across the grid.
- **Minify:** a weak game shrinks to a small, sparse flake. A match with 0 kills has no arms at all, just the centre and death dots.
- **Small change, big effect:** twigs only appear when I got assists, and the spin only turns one way or the other, but together they make every flake different.

## Put to another use
Snow is usually seasonal decoration. Here a winter scene is used to show gaming performance. The background snow has no data, it only sets the mood, while the snowflakes in the grid carry all the data.

## Eliminate
- No axes, gridlines or numbers on the main view. The key on the right and the hover tooltip explain everything.
- Map and headshot % are left out of the shape itself and only appear in the tooltip, so the flake stays readable.
- I dropped the music, mood and social variables from Part 1 and kept only data that is recorded for every match.

## Rearrange (Reverse)
- **S** rearranges the grid from date order to combat score order, so my best games cluster at the top.
- **V** reverses the order, so I can read newest first, or lowest score first.
- **R** hides every loss and draw, so only the wins are left standing.
- Each rearrangement tells a different story from the same 100 objects.

---

# ESCAPE model: how I used it

The ESCAPE model is the Dear Data version of SCAMPER. This is how each part shows up in the Snowfall Archive.

## Explore Expressive Effects
I explored movement and light instead of a still picture: flakes drift down into place when the sketch starts, each one spins at a speed set by its damage delta, wins glow, and highlight games sparkle and twinkle.

## Specialise
I made the general Dear Data symbol idea specific to Valorant. The parts of a snowflake map onto parts of a match: arms are kills, twigs are assists and the dots in the middle are deaths. Spin direction is a detail only my data has, showing whether I dealt more damage than I took.

## Combine
Two inspirations came together: Dear Data's one-symbol-per-item postcards and the look of a winter night sky. Joined up, they give a field of 100 unique snowflakes, one per match.

## Adapt (Reverse, Modify, Substitute)
- **Reverse:** V flips the order of the grid.
- **Modify:** size, arm count, twigs and spin all change with the stats.
- **Substitute:** snowflakes stand in for bars, and agent colours stand in for a legend of names.

## Put to Another Use
The snowflake is usually a symbol of winter. I used it for match performance data instead.

## Eliminate
I removed axes, numbers and extra variables so the flakes stay clean. Detail only appears when you hover.

---

## Reflection
- **Rejected:** the music, mood and social variables from Part 1. Recording them by hand for every round was too slow to reach 100 reliable observations, so I moved to match data that is logged automatically.
- **What communicated best:** the glowing halo for wins and the size for combat score. You can spot strong games across the grid straight away.
- **How the design changed:** Part 1 used a 'GameRound' object with rhythm marks and outlines. For Part 2 I kept the one-object-per-observation idea but turned each object into a snowflake, so more fields fit into one shape.

My early SCAMPER questions from Part 1 are in [part1/README.md](../part1/README.md).
