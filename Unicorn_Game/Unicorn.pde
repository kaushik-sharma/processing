class Unicorn {
  float r;
  float x;
  float y;
  float vy;
  float gravity;

  Unicorn() {
    this.r = 50;
    this.x = 50;
    this.y = height - this.r;
    this.vy = 0;
    this.gravity = 2;
  }

  void collision() {
    for (Train train : trains) {
      if (this.x + this.r >= train.x && this.y + this.r >= train.y) {
        gameOver();
        return;
      }
    }
  }

  void jump() {
    if (!gameOver && this.y == height - this.r) {
      this.vy = -35;
    }
  }

  void move() {
    this.y += this.vy;
  }

  void gravity() {
    this.vy += this.gravity;
    this.y = constrain(this.y, 0, height - this.r);
  }

  void show() {
    noStroke();
    fill(51);
    rect(this.x, this.y, this.r, this.r);
  }
}
