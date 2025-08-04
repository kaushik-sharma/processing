class Photon {

  PVector pos;
  PVector vel;
  ArrayList<PVector> history;
  boolean stopped;

  Photon(float x, float y) {
    this.pos = new PVector(x, y);
    this.vel = new PVector(-c, 0);
    this.history = new ArrayList<PVector>();
    this.stopped = false;
  }

  void stop() {
    this.stopped = true;
  }

  void update() {
    if (!this.stopped) {
      this.history.add(this.pos.copy());
      PVector deltaV = this.vel.copy();
      deltaV.mult(dt);
      this.pos.add(deltaV);
    }
  }

  void show() {
    stroke(255, 0, 0);
    strokeWeight(4);
    point(this.pos.x, this.pos.y);

    strokeWeight(2);
    noFill();
    beginShape();    
    for (PVector v : history) {
      vertex(v.x, v.y);
    }
    endShape();
  }
}
