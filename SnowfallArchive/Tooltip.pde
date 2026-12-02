/*
  Tooltip
  Draws a dark box next to the mouse with the stats of the hovered snowflake.
  The box sizes itself to the longest line and stays inside the window.
*/

class Tooltip {

  int lineHeight = 18;
  int padding = 10;


  void display(Snowflake flake) {
    String[] lines = flake.describe();
    textFont(bodyFont);

    // Width comes from the longest line of text.
    float boxWidth = 0;
    for (String line : lines) {
      boxWidth = max(boxWidth, textWidth(line));
    }
    boxWidth += padding * 2;
    float boxHeight = lines.length * lineHeight + 12;

    // Sit just below and right of the mouse, but never off the edge of the window.
    float boxX = constrain(mouseX + 16, 5, width - boxWidth - 5);
    float boxY = constrain(mouseY + 16, 5, height - boxHeight - 5);

    noStroke();
    fill(6, 10, 26, 235);
    rect(boxX, boxY, boxWidth, boxHeight, 5);

    // A strip down the left edge in the agent's colour.
    fill(flake.tint);
    rect(boxX, boxY, 4, boxHeight, 5, 0, 0, 5);

    textAlign(LEFT, TOP);
    for (int i = 0; i < lines.length; i++) {
      if (i == 0) {
        fill(255);
      } else {
        fill(205, 218, 240);
      }
      text(lines[i], boxX + padding + 2, boxY + 7 + i * lineHeight);
    }
  }
}


