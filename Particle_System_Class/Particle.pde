class Particle {
  
  PVector location;
  PVector velocity;
  PVector acceleration;

  float lifespan = 255;

  Particle() {
    acceleration = new PVector(0, 0.05);
    velocity = new PVector(random(-1, 1), random(-1, -1));
    location = new PVector(width / 2, 50);
  }

  void update() {
    velocity.add(acceleration);
    location.add(velocity);

    lifespan -= 2;
  }

  void display() {
    stroke(0, lifespan);
    strokeWeight(2);
    fill(127, lifespan);
    ellipse(location.x, location.y, 12, 12);
  }

  boolean isDead() {
    return (lifespan <= 0);
  }
}
