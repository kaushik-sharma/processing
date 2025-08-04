class Cell {
  int value;
  PVector gridPos;
  boolean filled;

  Cell(int value, PVector gridPos, boolean filled) {
    this.value = value;
    this.gridPos = gridPos;
    this.filled = filled;
  }

  int getValue() {
    return this.value;
  }

  boolean getFilled() {
    return this.filled;
  }

  void show() {
    pushMatrix();
    translate(0, scl);
    int x = (int) this.gridPos.y * scl;
    int y = (int) this.gridPos.x * scl;
    if (this.value != 0) {
      strokeWeight(4);
      if (this.filled) {
        stroke(255, 0);
        fill(board.c);
      } else {
        stroke(board.c);
        fill(255);
      }
      rect(x, y, scl, scl, 50);
      fill(0);
      textFont(createFont("Comic Sans MS", scl / 2));
      textAlign(CENTER, CENTER);
      text(this.value + "", x, y, scl, scl);
    }
    popMatrix();
  }

  void move() {
    int i = (int) this.gridPos.x;
    int j = (int) this.gridPos.y;
    int newI = -1;
    int newJ = -1;
    if (i - 1 >= 0 && board.getCellValue(i - 1, j) == 0) {
      newI = i - 1;
      newJ = j;
    } else if (j + 1 < grid && board.getCellValue(i, j + 1) == 0) {
      newI = i;
      newJ = j + 1;
    } else if (i + 1 < grid && board.getCellValue(i + 1, j) == 0) {
      newI = i + 1;
      newJ = j;
    } else if (j - 1 >= 0 && board.getCellValue(i, j - 1) == 0) {
      newI = i;
      newJ = j - 1;
    }
    if (newI != -1 && newJ != -1) {
      board.prevMovedCellValue = this.value;
      Cell temp = new Cell(board.getCellValue(newI, newJ), new PVector(i, j), board.getCellFilled(newI, newJ));
      board.cells[newI][newJ] = new Cell(this.value, new PVector(newI, newJ), this.filled);
      board.cells[i][j] = new Cell(temp.value, temp.gridPos, temp.filled);
      if (currentStatus == GameStatus.NOT_STARTED) {
        currentStatus = GameStatus.PLAYING;
        startTime = millis();
      }
      if (currentStatus == GameStatus.PLAYING || currentStatus == GameStatus.SOLVING) {
        moves++;
        board.checkSolved();
      } else if (currentStatus == GameStatus.SHUFFLING) {
        board.shuffleCount++;
      }
    }
  }
}
