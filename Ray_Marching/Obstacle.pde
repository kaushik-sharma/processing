class Obstacle {

  PVector pos = new PVector();
  float r;
  PVector vel = PVector.random2D();

  Obstacle(float x, float y, float r) {
    this.pos.x = x;
    this.pos.y = y;
    this.r = r;
  }

  void update() {
    this.pos.add(this.vel);
  }

  void boundary() {
    if (this.pos.x <= this.r || this.pos.x >= width - this.r ||
      this.pos.y <= this.r || this.pos.y >= height - this.r) {
      this.vel.mult(-1);
    }
  }

  void show() {
    noFill();
    strokeWeight(1);
    stroke(255, 50);
    ellipse(this.pos.x, this.pos.y, this.r * 2, this.r * 2);
  }

  void highlight() {
    noFill();
    strokeWeight(2);
    stroke(0, 255, 0);
    ellipse(this.pos.x, this.pos.y, this.r * 2, this.r * 2);
  }
}
