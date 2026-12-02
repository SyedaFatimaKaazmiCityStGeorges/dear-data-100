# SCAMPER Development Notes for the Dear Data 100 project

## Substitute
Make a more expressive visual object instead of a more conventional chart

## Combine
How to combine gaming, music, mood and social-experience variables in one visual object so that it makes sense and not be unreadable?

## Adapt
Can I find inspiration in gaming interfaces, music visuals, timelines or diaries' visual languages for the project?

## Modify
What parts of the data could I change in size, colour, shape, movement, texture or repetition?

## Put to another use
Can a musical characteristic be encoded from textual to visual

## Eliminate
What is unnecessary and doesn't need to be put into the dataset? Could be variables, visual elements or information.

## Reverse / Rearrange
Different stories could be revealed depending on differences in chronological, mood-based, music-based, or interaction-based arrangements.

## Reflection on completed project future prompts
- What did I predict before collecting the data?
- What patterns surprised me?
- Which visual characteristic communicated the best?
- What did I reject in the process of the project and why?
- How did the design change as the dataset grew in number?

---

# Final SCAMPER decisions: Snowfall Archive (Part 2)

## Substitute
Snowflakes replace a bar chart or a stats table. A match turns into a crystal instead of a row of numbers.

## Combine
One shape carries ten pieces of data at once: agent, score, kills, deaths, assists, result, placement, badges, damage delta and position in time.

## Adapt
Dear Data used hand-drawn symbols on postcards. I adapted that idea into code, where the symbol is built from the numbers.

## Modify
Arms, twigs, size and spin all change with my stats, so a strong game grows a big, full crystal and a bad one is small and sparse. Wins glow.

## Put to another use
A winter scene, usually decoration, is used to show gaming performance.

## Eliminate
No axes, gridlines or numbers on the main view. The key on the right and the hover tooltip explain everything.

## Reverse / Rearrange
Press S to reorder the grid from date order to combat score order, and R to filter down to wins only.

## Reflection
- **Rejected:** the music, mood and social variables from Part 1. Recording them by hand for every round was too slow to reach 100 reliable observations, so I moved to match data that is logged automatically.
- **What communicated best:** the glowing halo for wins and the size for combat score. You can spot strong games across the grid straight away.
- **How the design changed:** Part 1 used a 'GameRound' object with rhythm marks and outlines. For Part 2 I kept the one-object-per-observation idea but turned each object into a snowflake, so more fields fit into one shape.
