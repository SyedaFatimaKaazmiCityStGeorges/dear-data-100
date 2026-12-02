# Snowflake key

Each row of `snowflakes.csv` is one match. This is what each column means and what it does to the snowflake.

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
