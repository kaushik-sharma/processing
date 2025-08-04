class Ball {

  int r;
  int x;
  int y;
  int speed;
  color c;
  boolean shoot;

  Ball(color c) {
    this.r = scl / 2 - 5;
    this.x = width / 2;
    this.y = height - r;
    this.speed = 5;
    this.c = c;
    this.shoot = false;
  }

  void show() {
    noStroke();
    fill(this.c);
    ellipse(this.x, this.y, this.r * 2, this.r * 2);
  }

  void move() {
    if (!this.shoot) {
      this.x = this.x < this.r ? this.r : this.x > 800 - this.r ? 800 - this.r : mouseX;
    }
  }

  void shoot() {
    if (this.shoot)
      this.y -= this.speed;
  }

  boolean hits(Obstacle o) {
    return dist(this.x, this.y, o.x, o.y) <= this.r + o.r;
  }

  boolean matchColor(Obstacle o) {
    return this.c == o.c;
  }
}
