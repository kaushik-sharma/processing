class Spot {
  int i;
  int j;
  float f;
  float g;
  float h;
  ArrayList<Spot> neighbors;
  Spot previous;
  boolean wall;

  Spot(int i, int j) {
    this.i = i;
    this.j = j;
    this.f = 0;
    this.g = 0;
    this.h = 0;
    this.neighbors = new ArrayList<Spot>();
    this.wall = random(1) < 0.25;
  }

  void show(color c) {
    noStroke();
    if (this.wall) {
      fill(0);
    } else {
      fill(c);
    }
    circle(this.j * scale + scale / 2, this.i * scale + scale / 2, scale);
  }

  void addNeighbors() {
    for (int a = this.i - 1; a <= this.i + 1; a++) {
      for (int b = this.j - 1; b <= this.j + 1; b++) {
        if ((a >= 0 && a < rows) && (b >= 0 && b < cols) && (a != this.i || b != this.j)) {
          this.neighbors.add(spots[a][b]);
        }
      }
    }
  }
}
