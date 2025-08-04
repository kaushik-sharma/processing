class Circle {
  PVector pos;
  color c;
  float radius;
  boolean growing;

  Circle(PVector pos, color c) {
    this.pos = pos;
    this.c = c;
    this.radius = 1;
    this.growing = true;
  }

  void grow() {
    if (this.growing) {
      this.radius += 0.5;
    }
  }

  void checkStatus() {
    if (this.growing) {
      if (this.pos.x + this.radius > image.width || this.pos.x - this.radius < 0
        || this.pos.y + this.radius > image.height || this.pos.y - this.radius < 0) {
        this.growing = false;
        return;
      }

      for (Circle other : circles) {
        if (other != this) {
          float dist = dist(this.pos.x, this.pos.y, other.pos.x, other.pos.y);
          if (dist - 2 < this.radius + other.radius) {
            this.growing = false;
            return;
          }
        }
      }
    }
  }

  void show() {
    noStroke();
    fill(this.c);
    ellipse(this.pos.x, this.pos.y, this.radius * 2, this.radius * 2);
  }
}
