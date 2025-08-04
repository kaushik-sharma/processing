class Cell {

  int x, y;
  boolean alive;

  Cell(int x, int y) {
    this.x = x;
    this.y = y;
    if (random(1) < 0.5) {
      this.alive = true;
    } else {
      this.alive = false;
    }
  }

  Cell(Cell cell) {
    this.x = cell.x;
    this.y = cell.y;
    this.alive = cell.alive;
  }

  void show() {
    stroke(0);
    if (this.alive) {
      fill(0);
    } else {
      fill(255);
    }
    rect(this.x, this.y, scl, scl);
  }
}
