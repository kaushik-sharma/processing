class Pipe {
  float top;
  float bottom;
  float x;
  float w;
  float speed;
  color col;

  Pipe() {
    this.top = random(height / 2) - 25;
    this.bottom = random(height / 2) - 25;
    this.x = width;
    this.w = 20;
    this.speed = 2;
    this.col = color(random(255), random(255), random(255));
  }

  boolean hits(Bird bird) {
    return ((bird.y + d / 2 < this.top | bird.y + d / 2 > height - this.bottom) &
      (bird.x + d / 2 > this.x & bird.x + d / 2 < this.x + this.w));
  }

  void show() {
    fill(col);
    noStroke();
    rect(this.x, 0, this.w, this.top);
    rect(this.x, height - this.bottom, this.w, this.bottom);
  }

  void update() {
    if (!gameOver) {
      this.x -= this.speed;
    }
  }

  boolean isOffScreen() {
    return this.x <= -this.w;
  }
}
