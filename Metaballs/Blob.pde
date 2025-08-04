class Blob {
  PVector pos;
  float r;
  PVector vel;

  Blob(float x, float y) {
    pos = new PVector(x, y);
    vel = PVector.random2D();
    vel.mult(random(2, 5));
    r = random(10, 60);
  }

  void update() {
    pos.add(vel);

    if (pos.x >= width - r || pos.x <= 0 + r) {
      vel.x *= -1;
    }
    if (pos.y >= height - r || pos.y <= 0 + r) { 
      vel.y *= -1;
    }
  }

  void show() {
    noFill();
    stroke(0);
    strokeWeight(4);
    ellipse(pos.x, pos.y, r * 2, r * 2);
  }
}