/*
  NightSky
  The background: a dark blue gradient with gentle snow falling over it.
  It owns an array of SnowParticle objects and updates them every frame.
*/

class NightSky {

  SnowParticle[] particles;
  color topColour = color(10, 14, 38);
  color bottomColour = color(34, 52, 96);


  NightSky(int particleCount) {
    particles = new SnowParticle[particleCount];
    for (int i = 0; i < particleCount; i++) {
      particles[i] = new SnowParticle(i);
    }
  }


  void display() {
    drawGradient();
    for (SnowParticle particle : particles) {
      particle.fall();
      particle.display();
    }
  }


  // Thick horizontal lines, each one a little lighter than the one above.
  void drawGradient() {
    strokeWeight(4);
    for (int y = 0; y < height; y += 4) {
      float amount = y / (float) height;
      stroke(lerpColor(topColour, bottomColour, amount));
      line(0, y, width, y);
    }
  }
}


