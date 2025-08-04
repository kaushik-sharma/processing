class Obstacle {

  int r;
  int x;
  int y;
  color c;

  Obstacle(int x, int y, color c) {
    this.r = scl / 2 - 5;
    this.x = x;
    this.y = y;
    this.c = c;
  }

  void show() {
    noStroke();
    fill(this.c);
    ellipse(this.x, this.y, this.r * 2, this.r * 2);
  }
}
