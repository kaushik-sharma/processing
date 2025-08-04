class Tile {
  int x;
  int y;
  boolean[] walls;
  boolean visited;

  Tile(int x, int y) {
    this.x = x;
    this.y = y;
    this.walls = new boolean[] {true, true, true, true};
    this.visited = false;
  }

  void highlight() {
    noStroke();
    fill(0, 0, 255);
    rect(this.x, this.y, scale, scale);
  }

  void show() {
    noStroke();
    if (this.visited) {
      fill(255, 0, 255);
    } else {
      fill(51);
    }
    rect(this.x, this.y, scale, scale);

    strokeWeight(2);
    stroke(255);
    if (this.walls[0]) {
      line(this.x, this.y, this.x + scale, this.y);
    }
    if (this.walls[1]) {
      line(this.x + scale, this.y, this.x + scale, this.y + scale);
    }
    if (this.walls[2]) {
      line(this.x + scale, this.y + scale, this.x, this.y + scale);
    }
    if (this.walls[3]) {
      line(this.x, this.y + scale, this.x, this.y);
    }
  }
}
