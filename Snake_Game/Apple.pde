class Apple {
  PVector pos;

  Apple() {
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
      if (poisons != null && poisons.size() > 0) {
        for (Poison poison : poisons) {
          if (this.pos.x == poison.pos.x & this.pos.y == poison.pos.y) {
            found = true;
            break;
          }
        }
      }
    } while (found);
  }

  void show() {
    noStroke();
    fill(255, 0, 0);
    ellipse(this.pos.x * scl + scl / 2, this.pos.y * scl + scl / 2, scl, scl);
  }
}