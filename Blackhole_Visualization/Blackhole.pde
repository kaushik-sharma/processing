class Blackhole {
  
  PVector pos;
  float M, rs;

  Blackhole(float x, float y, float M) {
    this.pos = new PVector(x, y);
    this.M = M;
    this.rs = (2 * G * this.M) / (c * c);
  }

  void pull(Photon photon) {
    PVector force = PVector.sub(this.pos, photon.pos);
    float r = force.mag();
    float fg = G * this.M / (r * r);
    force.setMag(fg);
    photon.vel.add(force);
    photon.vel.setMag(c);

    if (r < this.rs) {
      photon.stop();
    }
  }

  void show() {
    translate(this.pos.x, this.pos.y, 0);

    fill(0);
    noStroke();
    sphere(this.rs);

    noFill();
    stroke(100, 100);
    sphere(this.rs * 3 + 32);

    noFill();
    stroke(255, 150, 0, 100);
    sphere(this.rs * 1.5 + 16);
  }
}
