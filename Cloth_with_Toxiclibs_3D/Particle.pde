class Particle extends VerletParticle3D {

  Particle(float x, float y, float z) {
    super(x, y, z);
  }

  void display() {
    pushMatrix();
    translate(this.x, this.y, this.z);
    popMatrix();
  }
}
