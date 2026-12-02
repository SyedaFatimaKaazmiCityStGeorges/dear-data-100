/*
  AgentPalette
  Keeps the agent names and their colours together in one place,
  so the snowflakes and the legend always use the same colour for the same agent.
*/

class AgentPalette {

  String[] agentNames = {"Reyna", "Hush", "Raze", "Sage", "Skye", "Fade", "Gekko", "Miks"};

  color[] agentColours = {
    color(196, 120, 255),   // Reyna  purple
    color(110, 200, 255),   // Hush   light blue
    color(255, 150, 70),    // Raze   orange
    color(90, 235, 205),    // Sage   teal
    color(140, 230, 110),   // Skye   green
    color(120, 130, 230),   // Fade   indigo
    color(210, 255, 90),    // Gekko  lime
    color(255, 130, 190)    // Miks   pink
  };

  color unknownAgent = color(220, 225, 240);


  // Returns the colour for an agent, or pale grey if the agent isn't in the list.
  color colourFor(String agent) {
    for (int i = 0; i < agentNames.length; i++) {
      if (agentNames[i].equals(agent)) {
        return agentColours[i];
      }
    }
    return unknownAgent;
  }
}



