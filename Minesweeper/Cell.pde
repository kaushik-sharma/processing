class Cell {

  int x;
  int y;
  color color1;
  color color2;
  boolean mine;
  boolean revealed;
  int neighborMines;
  boolean flag;

  Cell(int x, int y, color color1, color color2, int colorFlip) {
    this.x = x;
    this.y = y;
    if (colorFlip % 2 == 0) {
      this.color1 = color1;
      this.color2 = color2;
    } else {
      this.color1 = color(color1, 127);
      this.color2 = color(color2, 127);
    }
    this.revealed = false;
    this.neighborMines = 0;
    this.flag = false;
  }

  void show() {
    if (revealed) {
      noStroke();
      fill(color2);
      rect(x, y, scl, scl, 10);
      if (mine) {
        noStroke(); 
        fill(0);
        ellipse(x + scl / 2, y + scl / 2, scl / 2, scl / 2);
      } else {
        if (neighborMines > 0) {
          fill(0);
          textSize(scl / 2);
          textAlign(CENTER, CENTER);
          text(neighborMines + "", x, y, scl, scl);
        }
      }
    } else if (!revealed) {
      noStroke();
      fill(color1);
      rect(x, y, scl, scl, 10);
      if (flag) {
        noStroke();
        fill(255, 0, 0);
        triangle(x + scl / 2, y + 10, x + scl - 10, y + scl - 10, x + 10, y + scl - 10);
      }
    }
  }
}
