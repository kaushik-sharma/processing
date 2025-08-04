class Particle extends VerletParticle2D {

  Particle(float x, float y) {
    super(x, y);
  }

  void display() {
    stroke(0);
    fill(255);
    ellipse(this.x, this.y, 10, 10);
  }
}
