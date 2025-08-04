int d = 32;

class Bird {
  float x;
  float y;
  float gravity;
  float lift;
  float velocity;
  color col;

  Bird() {
    this.x = 64;
    this.y = height / 2;
    this.gravity = 0.6;
    this.lift = -15;
    this.velocity = 0;
    this.col = color(random(255), random(255), random(255));
  } 

  void show() {
    fill(col);
    noStroke();
    ellipse(this.x, this.y, d, d);
  }

  void update() {
    if (!gameOver) {
      this.velocity += this.gravity;
      this.velocity *= 0.9;
      this.y += this.velocity;
      if (this.y >= height - d / 2) {
        this.y = height - d / 2;
        this.velocity = 0;
      }
      if (this.y <= d / 2) {
        this.y = d / 2;
        this.velocity = 0;
      }
    }
  }

  void up() {
    if (!gameOver) {
      this.velocity += this.lift;
    }
  }
}
