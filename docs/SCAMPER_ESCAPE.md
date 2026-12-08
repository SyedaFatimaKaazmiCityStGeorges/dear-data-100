# SCAMPER and ESCAPE: Snowfall Archive

How my creative decisions fit the SCAMPER and ESCAPE models.

# SCAMPER

## Substitute
Dear Data swapped plain charts for hand-drawn symbols, so I swapped my match stats for snowflakes. A match becomes a crystal instead of a row in a table, and a falling-snow night sky replaces a plain chart background.

## Combine
One snowflake carries the game and me at the same time:
- **The game:** agent, combat score, kills, deaths, assists, result, placement, badges and damage delta.
- **Me:** mood change, music genre, team comms and how teammates reacted to my gender.

I also combined two data sources, tracker.gg stats and my own log, joined by match number.

## Adapt
Dear Data's symbols are drawn by hand. I adapted the idea for code, so the CSV draws the picture. Real snowflakes have six arms, but mine have one arm per kill, so the shape itself carries data. I adapted everyday symbols too: a music note for music, and a speech bubble for comms.

## Modify (Magnify / Minify)
- **Magnify:** a high combat score grows a big crystal, wins glow, and a big mood change gets a thick ring.
- **Minify:** a weak game shrinks to a small, sparse flake. A match with 0 kills has no arms at all.
- **Small change, big effect:** a ring's colour (pink up, blue down) shows at a glance whether a match lifted or dropped my mood.

## Put to another use
Snow is usually seasonal decoration. Here a winter scene shows gaming performance and how gaming makes me feel. The background snow carries no data, it only sets the mood.

## Eliminate
- No axes, gridlines or numbers on the main view. The key and the hover tooltip explain everything.
- Map and headshot % are left out of the shape and only appear in the tooltip.
- From my Part 1 plan I dropped music energy and the overall social score, and kept the fields that answer my question most directly: genre, mood, comms and gender reaction.

## Rearrange (Reverse)
- **S** sorts by combat score, so my best games are at the top.
- **M** sorts by mood change, so the matches that lifted my mood are at the top and the ones that dropped it sink to the bottom.
- **V** reverses whichever order is showing.
- **R** fades out every loss and draw, leaving only the wins.
- Each rearrangement tells a different story with the same 100 objects.

---

# ESCAPE

ESCAPE is the Dear Data version of SCAMPER. This is how each part shows up in the Snowfall Archive.

## Explore Expressive Effects
Flakes drift down into place when the sketch starts. Each one spins at a speed set by its damage delta, wins glow, highlight games twinkle, and the mood rings change colour.

## Specialise
I made the general Dear Data idea specific to me as a woman playing Valorant. The parts of a snowflake map to parts of a match, and the corner symbols show my side of it: music, comms and how teammates reacted to my gender.

## Combine
Two inspirations: Dear Data's one-symbol-per-item postcards, and a winter night sky. Together they make a field of 100 different snowflakes, one per match.

## Adapt (Reverse, Modify, Substitute)
- **Reverse:** V flips the order of the grid.
- **Modify:** size, arms, twigs, spin and ring thickness all change with the data.
- **Substitute:** snowflakes instead of bars, colours instead of name labels, and symbols (notes, bubbles) instead of words.

## Put to Another Use
The snowflake is usually a symbol of winter. I used it for match performance and mood instead.

## Eliminate
No axes, numbers or long labels on the flakes. Details only appear when you hover.

---

# Reflection
- **Part 1 to Part 2:** Part 1 used a `GameRound` object per round. Part 2 keeps one object per observation, but each object is a snowflake per match, so the game stats and my personal log fit in one shape.
- **What communicates best:** the glowing halo for wins and size for combat score make strong games easy to spot. The mood ring colours make the M sort easy to read: pink at the top, blue at the bottom.
- **Data status:** the personal log currently holds placeholder values. The sketch marks this on screen until my real log replaces it.
