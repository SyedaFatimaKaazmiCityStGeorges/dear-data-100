# My Personal Valorant Soundtrack - Dear Data 100

## Project
This repository was made for my IN1007 Creative Coding project **Dear Data 100**.

**The Research Question**
> This is what I ended up asking myself. How do music, performance, and my social interactions shape my overall experience playing Valorant as a woman?

The project will depict a dataset that I collect over time from my own Valorant games. **One Valorant round is ONE observation.** The final Processing sketch will show those 100+ data observations.

## What am I really collecting in these observations?
For each round, I plan to record a small set of variables covering:
- Valorant performance / info (map, agent, result, kills, deaths)
- Music (whether music is playing, the genre, energy)
- Mood before and after the round
- Social experience
- Whether gender was relevant during the game/interactions

No usernames, Riot IDs, names, recordings, or other identifying information about myself or players will be stored.

## Processing concept
Each observation becomes part of the 'GameRound' class and will be displayed as its own visual object. Visual language is a work in progress so it can be evolved throughout the experiment and SCAMPER instead of being fixed before the data is collected.

Current prototype encodings include:
- kills -> object size
- mood change -> visual intensity
- music energy -> rhythm marks
- social experience -> outline weight
- gender visibility -> additional outer layer on the object

## Assessment development
### Part 1
I will develop:
- A working Processing sketch
- A genuinely collected set of observations
- A working code/method that returns a proper/accurate value
- This dedicated GiHub repository updating it over the few weeks

### Part 2
The final result I wish to create is:
- At least 100 displaying data sets
- SCAMPER worthy creative decisions I will explain on the page
- 'GameRound' class creation
- Coding objects and outputting the observations

## Repository contents
- 'MyValorantSoundTrack/MyValorantSoundTrack.pde' - Part 1 Processing sketch
- 'MyValorantSoundTrack/data/valorant_rounds_001-100.csv' - Part 1 collected data
- 'SnowfallArchive/' - **Part 2 final sketch (the one to mark)**, split into one tab per class
- 'SnowfallArchive/data/snowflakes.csv' - Part 2 data, 100 matches
- 'START_HERE.md' - How to run the sketches
- 'DATA_DICTIONARY.md' - What every column means, for both datasets
- 'SCAMPER_NOTES.md' - SCAMPER development notes, final SCAMPER decisions and the ESCAPE model

---

## Part 2 final sketch: Snowfall Archive

For the Week 10 check-in I changed direction. Logging music, mood and social details by hand every round was slow, so for the final sketch I used my Valorant match history from tracker.gg, which records every match automatically.

**Dataset:** my last 100 Valorant Swiftplay matches, 24 Sep to 25 Nov 2026. One match is ONE observation, so the sketch shows exactly 100 data items.

**Visual idea:** each match becomes a snowflake. A strong game grows a big, full crystal and a weak one stays small and sparse, so no two flakes look the same.

**Encodings:**
- agent -> colour
- combat score (ACS) -> size
- kills -> number of arms
- assists -> twigs on each arm
- deaths -> dots in the middle ring
- win -> glowing halo, draw -> dashed ring
- top 3 or MVP -> gold centre
- clutch, 4k or ace -> sparkle
- damage delta -> spin direction and speed

**Classes and objects:**
The sketch is split into tabs, one class per tab, so each part is easy to find.

| Tab | Class | What it does |
|---|---|---|
| 'SnowfallArchive.pde' | main tab | Loads the CSV, creates every object, runs 'draw()', handles the keys |
| 'Snowflake.pde' | 'Snowflake' | One match. Stores its stats, works out size, colour and spin, moves to its grid cell and draws itself |
| 'AgentPalette.pde' | 'AgentPalette' | Keeps each agent's colour in one place so the flakes and the key always match |
| 'MatchSummary.pde' | 'MatchSummary' | Adds up wins, kills, deaths and ACS across all 100 matches. Methods return the win rate, K/D and average ACS |
| 'Legend.pde' | 'Legend' | Draws the key panel, agent colours, totals and controls |
| 'Tooltip.pde' | 'Tooltip' | Draws the stats box for whichever flake the mouse is over |
| 'NightSky.pde' | 'NightSky' | Draws the gradient background and owns the falling snow |
| 'SnowParticle.pde' | 'SnowParticle' | One background snow dot (decoration, no data) |

How it runs:
1. 'setup()' reads 'snowflakes.csv' and creates 100 'Snowflake' objects, one per row.
2. 'MatchSummary', 'Legend', 'Tooltip' and 'NightSky' objects are created next.
3. 'arrangeFlakes()' gives every flake a cell in the 10 by 10 grid, by date or by combat score.
4. Each frame, 'draw()' calls 'update()' and 'display()' on every flake, then draws the legend and the tooltip.

Examples of methods that return a value: 'MatchSummary.winRate()', 'MatchSummary.killDeathRatio()', 'Snowflake.isWin()', 'Snowflake.describe()' and 'AgentPalette.colourFor()'.

**Interaction:** hover over a flake for its stats, press S to sort by date or combat score, press R to show only wins, press V to reverse the order.

### How Part 2 compares to my targets
- 100 observations shown, one object each (the marking criterion is 100 items)
- Class + objects completed
- Creative decisions justified with SCAMPER and the ESCAPE model in 'SCAMPER_NOTES.md'
