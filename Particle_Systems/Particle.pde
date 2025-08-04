class Particle {
  PVector location;
  PVector velocity;
  PVector acceleration;

  float lifespane = 250;

  Particle(PVector l) {
    acceleration = new PVector(0, 0.05);
    velocity = new PVector(random(-1, 1), random(-1, -1));
    location = l.get();
  }

  void update() {
    velocity.add(acceleration);
    location.add(velocity);

    lifespane -= 2;
  }

  void display() {
    stroke(0, lifespane);
    strokeWeight(2);
    fill(127, lifespane);
    ellipse(location.x, location.y, 12, 12);
  }

  boolean isDead() {
    return lifespane <= 0;
  }
}