class Train {
  float r;
  float x;
  float y;

  Train() {
    this.r = 100;
    this.x = width;
    this.y = height - this.r;
  }

  void move() {
    if (!gameOver) {
      this.x -= 16;
    }
  }

  void checkOffScreen() {
    if (this.x < -50) {
      trains.remove(this);
    }
  }

  void show() {
    noStroke();
    fill(51);
    rect(this.x, this.y, this.r, this.r);
  }
}
