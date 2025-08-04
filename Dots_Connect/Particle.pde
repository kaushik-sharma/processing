class Particle {
  PVector pos;
  int radius;
  PVector dir;
  int speed;
  int range;

  Particle() {
    pos = new PVector(random(width), random(height));
    radius = 5;
    dir = new PVector(random(1) < 0.5 ? 1 : -1, random(1) < 0.5 ? 1 : -1);
    speed = 1;
    range = 100;
  }

  void show() {
    noStroke();
    fill(255);
    circle(pos.x, pos.y, radius * 2);
  }

  void move() {
    pos.add(new PVector(dir.x * speed, dir.y * speed));
  }

  void edges() {
    if (pos.x <= 0 || pos.x >= width) {
      dir.x *= -1;
    } else if (pos.y <= 0 || pos.y >= height) {
      dir.y *= -1;
    }
  }

  void connect() {
    for (Particle particle : particles) {
      if (particle != this) {
        float dist = PVector.dist(this.pos, particle.pos);
        if (dist <= range) {
          color c = color(255, map(dist, 0, range, 255, 0));
          strokeWeight(3);
          stroke(c);
          line(this.pos.x, this.pos.y, particle.pos.x, particle.pos.y);
        }
      }
    }
  }
}
