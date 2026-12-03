# SCAMPER and ESCAPE: Snowfall Archive

How my creative decisions relate to the SCAMPER and ESCAPE models.

# SCAMPER

## Substitute
I replaced the plain charts with hand-drawn symbols in Dear Data, so I replaced the match stats with snowflakes. A match turns into a crystal rather than a row in a table, and the falling snow is substituted for a plain chart background.

## Combine
Ten pieces of data are attached to one snowflake, all in one shape: agent, combat score, kills, deaths, assists, result, placement, badges, damage delta and position in time. I also combined the Dear Data postcard idea with a winter night scene.

## Adapt
Dear Data's symbols are drawn by hand. I took the idea for code, and made a symbol that is constructed directly from the numbers, and the CSV draws the picture. All snowflakes have six arms, but I made the number of arms correspond to the number of kills, hence the shape includes data.

## Modify (Magnify / Minify)
The high combat score results in a growth of a big crystal, and wins are awarded a glowing halo, making them more visible from a distance across the grid.
A weak game will turn into a small, sparse flake. If there are no kills in a match, then there are no arms in the match, only the centre and death dots.
The twigs only show up when I get assists, and the spin only rotates in one direction or the other, but combined they create an infinite number of flakes.

Use for another purpose.
Snow is typically a seasonal decoration. Here a winter scene is used to show gaming performance. The background snow does not contain any data, it is just for setting the mood, but the snowflakes in the grid contain all the data.

## Eliminate
Main view with no axes, gridlines or numbers. Everything is explained by the key on the right and the hover tooltip.
- Map and headshot % are not part of the shape, but are only displayed in the flake tooltip, thus the flake remains readable.
In Part 1 I had the music, mood and social variables but in this part I only had the data that is recorded for every match.

## Rearrange (Reverse)
Score order is reversed by -S, so that my best games are grouped together at the top.
I can read newest first or lowest score first with -V.
Only wins are left standing, as -R covers all losses and draws.
- Each of the rearrangements tells a different story, using the same 100 objects.

---

# ESCAPE model: how I used it

ESCAPE is Dear Data's version of SCAMPER. Each part appears in the Snowfall Archive like this.

## Explore Expressive Effects
The sketch begins with flakes drifting down and placing themselves when the sketch is played, each flake spins at a rate determined by its damage delta, glows when damaged, and highlight games sparkle and twinkle.

## Specialise
I made the general Dear Data symbol idea specific to Valorant. Arms are kills, twigs are assists and the dots in the center are deaths. My data has information on spin direction, which indicates if I inflicted more damage than I received.

## Combine
The idea combined two inspirations: Dear Data's postcards, which were one-symbol-per-item, and the image of a winter night sky. Together, they form a field of 100 different snowflakes, each for a match.

Adapt (Reverse, Modify, Substitute)
V = Reverse: Reverses the order of the grid.
- Size, arm count, twigs and spin all change with the stats.
The snowflakes are substituted for bars and the agent colours are substituted for a legend of names.

Use in a different way.Use in another manner.
The snowflake is usually a symbol of winter. I instead used it for match performance data.

## Eliminate
Eliminated axes, numbers and additional variables to keep flakes clean. Only appears when hovered.

---

## Reflection
The variables from Part 1 were music, mood and social and were rejected. It was too slow to do by hand to get 100 reliable observations per round, so I switched to match data that is logged automatically.
What communicated best: glowing halo for wins and size for combat score. Strong games are easy to identify on the grid and can be identified immediately.
In Part 1, the design was created using a 'GameRound' object with rhythm marks and outlines. In Part 2, I maintained the one-object-per-observation concept, but made each object a snowflake, so more fields could be in one shape.

Questions I asked myself in my early SCAMPER work from Part 1 are in [part1/README.md](../part1/README.md).
