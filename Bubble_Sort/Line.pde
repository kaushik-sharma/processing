class Line {
  float h;

  Line() {
    h = random(height);
  }

  void show(int x) {
    stroke(255);
    line(x, height, x, height - h);
  }

  void swap(Line l) {
    Line t = new Line();
    t.h = this.h;
    this.h = l.h;
    l.h = t.h;
  }
}
