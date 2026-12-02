/*
  SnowParticle
  One background snow dot. This is decoration only, it doesn't carry any data.
  Faster particles are drawn bigger, which makes them look closer.
*/

class SnowParticle {

  float x;
  float y;
  float speed;
  int seed;     // gives each particle its own sway timing


  SnowParticle(int particleNumber) {
    x = random(width);
    y = random(height);
    speed = random(0.3, 1.4);
    seed = particleNumber;
  }


  // Falls down and sways left and right. Once it leaves the bottom
  // it goes back to the top at a new random x.
  void fall() {
    y += speed;
    x += sin(frameCount * 0.01 + seed) * 0.3;

    if (y > height) {
      y = -5;
      x = random(width);
    }
  }


  void display() {
    noStroke();
    fill(255, 70);
    float size = speed * 2.5;
    ellipse(x, y, size, size);
  }
}



