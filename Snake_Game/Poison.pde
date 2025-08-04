class Poison {
  PVector pos;

  Poison() {
    boolean found;
    do {
      found = false;
      this.pos = new PVector(floor(random(grid)), floor(random(grid)));
      for (PVector s : snake.pos) {
        if (this.pos.x == s.x & this.pos.y == s.y) {
          found = true;
          break;
        }
      }
      if (apple != null && (this.pos.x == apple.pos.x & this.pos.y == apple.pos.y)) {
        found = true;
      }
    } while (found);
  }

  void show() {
    noStroke();
    fill(0);
    ellipse(this.pos.x * scl + scl / 2, this.pos.y * scl + scl / 2, scl, scl);
  }
}