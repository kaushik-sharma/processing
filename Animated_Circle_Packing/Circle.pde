class Circle {
  PVector pos;
  color c;
  float radius;
  boolean growing;

  Circle(PVector pos) {
    this.pos = pos;
    this.c = color(random(256), random(256), random(256));
    this.radius = 1;
    this.growing = true;
  }

  void grow() {
    if (this.growing) {
      this.radius += 2;
    }
  }

  void checkStatus() {
    if (this.growing) {
      if (this.pos.x <= this.radius || this.pos.x >= width - this.radius
        || this.pos.y <= this.radius || this.pos.y >= height - this.radius) {
        this.growing = false;
        return;
      }

      for (Circle other : circles) {
        if (other != this) {
          float dist = dist(this.pos.x, this.pos.y, other.pos.x, other.pos.y);
          if (dist - 2 <= this.radius + other.radius) {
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
