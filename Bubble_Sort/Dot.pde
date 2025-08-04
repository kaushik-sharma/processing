class Dot {
  float y;
  color c;

  Dot() {
    y = random(height);
    c = color(random(255), random(255), random(255));
  }

  void swapY(Dot d) {
    Dot t = new Dot();
    t.y = this.y;
    this.y = d.y;
    d.y = t.y;
  }

  void swapC(Dot d) {
    Dot t = new Dot();
    t.c = this.c;
    this.c = d.c;
    d.c = t.c;
  }

  void show(int x) {
    fill(c);
    noStroke();
    ellipse(x, y, 1, 1);
  }
}
