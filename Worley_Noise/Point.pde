class Point {
  int dir_x = random(1) < 0.5 ? 1: -1;
  int dir_y = random(1) < 0.5 ? 1: -1;
  int speed = 2;
  PVector pos;

  Point() {
    this.pos = new PVector(random(width), random(height));
  }

  void move() {
    if (random(1) < 0.05) {
       if (noise(frameCount) < 0.5) {
         dir_x *= -1;
       } else {
         dir_y *= -1; 
       }
    }
    this.pos.x += this.dir_x * this.speed;
    this.pos.y += this.dir_y * this.speed;
    if (this.pos.x < 0 || this.pos.x > width) {
      this.dir_x *= -1;
    }
    if (this.pos.y < 0 || this.pos.y > height) {
      this.dir_y *= -1;
    }
  }

  int calc_dist(int x, int y) {
    return int(dist(this.pos.x, this.pos.y, x, y));
  }

  void show() {
    stroke(0, 255, 0);
    strokeWeight(8);
    point(this.pos.x, this.pos.y);
  }
}
