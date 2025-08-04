class Segment {

  PVector a;
  float angle = 0;
  float len;
  PVector b = new PVector();

  Segment(float x, float y, float len_, float i) {
    a = new PVector(x, y);
    len = len_;
    calculateB();
  }

  Segment(Segment parent, float len_, float i) {
    a = parent.b.copy();
    len = len_;
    calculateB();
  }

  void follow(float targetX, float targetY) {
    PVector target = new PVector(targetX, targetY);
    PVector dir = PVector.sub(target, a);
    angle = dir.heading();
    dir.setMag(len);
    dir.mult(-1);
    a = PVector.add(target, dir);
  }

  void follow(Segment child) {
    float targetX = child.a.x;
    float targetY = child.a.y;
    follow(targetX, targetY);
  }

  void setA(PVector pos) {
    a = pos.copy(); 
    calculateB();
  }

  void calculateB() {
    float dx = len * cos(angle);
    float dy = len * sin(angle);
    b.set(a.x + dx, a.y + dy);
  }

  void update () {
    calculateB();
  }

  void show() {
    stroke(255);
    strokeWeight(2);
    line(a.x, a.y, b.x, b.y);
  }
}