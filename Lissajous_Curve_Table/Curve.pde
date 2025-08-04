class Curve {
  ArrayList<PVector> path;
  PVector current;

  Curve() {
    this.path = new ArrayList<PVector>();
    this.current = new PVector();
  }

  void setX(float x) {
    this.current.x = x;
  }

  void setY(float y) {
    this.current.y = y;
  }

  void addPoint() {
    this.path.add(this.current);
  }

  void show() {
    stroke(255);
    strokeWeight(8);
    point(this.current.x, this.current.y);
    this.current = new PVector();

    stroke(255);
    strokeWeight(1);
    noFill();
    beginShape();
    for (PVector v : this.path) {
      vertex(v.x, v.y);
    }
    endShape();
  }
}
