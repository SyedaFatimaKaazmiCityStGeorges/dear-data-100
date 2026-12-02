# Data Dictionary

## Part 2: Snowfall Archive ('snowflakes.csv')

**Observation Unit:** one Valorant match.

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
| deaths | My deaths | Dots in the middle ring |
| assists | My assists | Twigs on each arm (up to 3) |
| ddDelta | Damage dealt minus damage taken, per round | Spin: clockwise if positive, anticlockwise if negative |
| hsPercent | Headshot percentage | Tooltip |
| acs | Average combat score | Size of the flake |
| badges | Highlights such as clutches, 3k, 4k, ace | Sparkle for a clutch, 4k or ace |

## Colours

Reyna purple, Hush light blue, Raze orange, Sage teal, Skye green, Fade indigo, Gekko lime, Miks pink.

---

## Part 1: MyValorantSoundTrack ('part1/MyValorantSoundTrack/data/valorant_rounds_001-100.csv')

**Observation Unit:** one Valorant round.

| Field | Meaning | Suggested Values |
|---|---|---|
| observation | Observation number | 1, 2, 3... |
| date | Date played | YY-MM-DD |
| map | Valorant game map | text |
| agent | Agent played that game | text |
| result | Match outcome | Win / Loss |
| kills | Kills in game | integer |
|deaths | Deaths in game | integer |
| musicPlaying | Was music playing? | Yes / No |
| musicGenre | What genre? | R&B, Pop, Rap, Other, None |
| musicEnergy | How hyper did the music make me | 1-5; use 0 if no music |
| moodBefore | My mood before the game | 1-5 |
| moodAfter | My mood after the game | 1-5 |
| genderVisible | Was my gender relevant in the game / the interactions? | Yes / No |
| interaction | Rating the interaction | None / Neutral / Positive / Negative |
| socialExperience | My rating of the overall social experience | 1-5 |
