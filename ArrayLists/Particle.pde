class Particle {
  PVector location;
  PVector velocity;
  PVector acceleration;
  float lifespan = 255;

  Particle() {
    this.acceleration = new PVector(0, 0.05);
    this.velocity = new PVector(random(-1, 1), random(-1, -1));
    this.location = new PVector(width / 2, 50);
  }

  void update() {
    this.velocity.add(this.acceleration);
    this.location.add(this.velocity);
    this.lifespan -= 2;
  }

  void display() {
    stroke(0, this.lifespan);
    strokeWeight(2);
    fill(127, this.lifespan);
    ellipse(this.location.x, this.location.y, 12, 12);
  }

  boolean isDead() {
    return this.lifespan <= 0;
  }
}