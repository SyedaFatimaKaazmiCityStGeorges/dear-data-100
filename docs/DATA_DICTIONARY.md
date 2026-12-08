# Data Dictionary

The sketch uses two CSV files in `SnowfallArchive/data/`. They are joined by row: row 1 of `personal.csv` belongs to match 1 in `snowflakes.csv`, and so on.

**Observation unit:** one Valorant Swiftplay match. 100 matches, 24 Sep to 25 Nov 2026.

---

## snowflakes.csv: game stats from tracker.gg

| Column | Meaning | On the snowflake |
|---|---|---|
| match | Match number, 1 is the oldest | Grid position (date order) |
| date | Day I played | Tooltip |
| map | Map played | Tooltip |
| agent | Agent I played | Colour |
| placement | Where I finished in the lobby (1 to 10, or MVP) | Gold centre if top 3 or MVP |
| teamScore / enemyScore | Final round score | Tooltip |
| result | Win, Loss or Draw | Win = glowing halo, Draw = dashed ring |
| rounds | Total rounds played | Tooltip |
| kills | My kills | One arm per kill |
| deaths | My deaths | Dots in the middle |
| assists | My assists | Twigs on each arm (up to 3) |
| ddDelta | Damage dealt minus damage taken, per round | Spin: clockwise if positive, anticlockwise if negative |
| hsPercent | Headshot percentage | Tooltip |
| acs | Average combat score | Size of the flake |
| badges | Highlights such as clutch, 3k, 4k, ace | Sparkle for a clutch, 4k or ace |

**Agent colours:** Reyna purple, Hush light blue, Raze orange, Sage teal, Skye green, Fade indigo, Gekko lime, Miks pink.

---

## personal.csv: my own log

| Column | Meaning | Allowed values | On the snowflake |
|---|---|---|---|
| match | Match number, same as snowflakes.csv | 1 to 100 | Joins the two files |
| musicGenre | Music playing during the match | None, Pop, Hip-Hop, R&B, EDM, Indie, Afrobeats | Coloured music note in the bottom corner. None = no note |
| moodBefore | My mood before the match | 1 (low) to 5 (high) | Used for mood change |
| moodAfter | My mood after the match | 1 (low) to 5 (high) | Used for mood change |
| comms | How my team communicated | None, Text, Voice | Speech bubble in the top corner: filled = voice, outline = text, none = no comms |
| genderReaction | How teammates reacted to me being a girl | Not mentioned, Neutral, Positive, Negative | Bubble colour: white, amber, green, red |
| source | Whether the row is my real log yet | placeholder or real | Orange note under the grid while any row is placeholder |

**Mood change** = moodAfter minus moodBefore (from -4 to +4). It sets the ring round the flake: pink if mood went up, blue if it went down, grey if it stayed the same. A thicker ring means a bigger change.

**Music colours:** Pop pink, Hip-Hop amber, R&B lilac, EDM mint, Indie sky blue, Afrobeats yellow.

**Status:** `personal.csv` currently holds placeholder values while I collect my real log.

---

## Part 1 plan: MyValorantSoundTrack

My original Part 1 plan logged one row per **round** with these fields. Part 2 keeps the same personal questions (music, mood, social, gender) but logs them per **match**, so they line up with the tracker.gg stats.

| Field | Meaning | Values |
|---|---|---|
| observation | Observation number | 1, 2, 3... |
| date | Date played | YY-MM-DD |
| map | Valorant map | text |
| agent | Agent played | text |
| result | Outcome | Win / Loss |
| kills | Kills | integer |
| deaths | Deaths | integer |
| musicPlaying | Was music playing? | Yes / No |
| musicGenre | Genre | R&B, Pop, Rap, Other, None |
| musicEnergy | How hyped the music made me | 1 to 5, 0 if no music |
| moodBefore | Mood before | 1 to 5 |
| moodAfter | Mood after | 1 to 5 |
| genderVisible | Was my gender relevant in the game or interactions? | Yes / No |
| interaction | Rating of the interaction | None / Neutral / Positive / Negative |
| socialExperience | Overall social experience | 1 to 5 |
