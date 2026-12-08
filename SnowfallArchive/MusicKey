/*
  MusicKey
  Keeps each music genre and its colour together, and draws the small
  music-note symbol that sits in the bottom-left corner of a flake's cell.
  "None" means no music was playing, so no note is drawn.
*/

class MusicKey {

  String[] genreNames = {"Pop", "Hip-Hop", "R&B", "EDM", "Indie", "Afrobeats"};

  color[] genreColours = {
    color(255, 140, 200),   // Pop        pink
    color(255, 190, 90),    // Hip-Hop    amber
    color(200, 150, 255),   // R&B        lilac
    color(110, 255, 210),   // EDM        mint
    color(150, 210, 255),   // Indie      sky blue
    color(255, 235, 110)    // Afrobeats  yellow
  };

  color unknownGenre = color(220, 225, 240);


  color colourFor(String genre) {
    for (int i = 0; i < genreNames.length; i++) {
      if (genreNames[i].equals(genre)) {
        return genreColours[i];
      }
    }
    return unknownGenre;
  }


  // A small quaver: a filled note head with a stem and a flag.
  // noteX, noteY is the centre of the note head.
  void drawNote(float noteX, float noteY, String genre, float opacity) {
    if (genre.equals("None")) {
      return;
    }
    color noteColour = colourFor(genre);

    noStroke();
    fill(noteColour, 255 * opacity);
    ellipse(noteX, noteY, 7, 5.5);

    stroke(noteColour, 255 * opacity);
    strokeWeight(1.3);
    line(noteX + 3, noteY, noteX + 3, noteY - 11);
    line(noteX + 3, noteY - 11, noteX + 7, noteY - 7);
  }
}
