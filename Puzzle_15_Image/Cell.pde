class Cell {
  PImage image;
  PVector homePos;
  PVector curPos;

  Cell(PImage image, PVector homePos, PVector curPos) {
    this.image = image;
    this.homePos = homePos;
    this.curPos = curPos;
  }

  void show() { 
    if (this.image != null) {
      int x = (int) this.curPos.y * scl;
      int y = (int) this.curPos.x * scl;
      image(this.image, x, y, scl, scl);
    }
  }

  void move() {
    int i = (int) this.curPos.x;
    int j = (int) this.curPos.y;
    int newI = -1;
    int newJ = -1;
    if (i - 1 >= 0 && board.cells[i - 1][j].image == null) {
      newI = i - 1;
      newJ = j;
    } else if (j + 1 < grid && board.cells[i][j + 1].image == null) {
      newI = i;
      newJ = j + 1;
    } else if (i + 1 < grid && board.cells[i + 1][j].image == null) {
      newI = i + 1;
      newJ = j;
    } else if (j - 1 >= 0 && board.cells[i][j - 1].image == null) {
      newI = i;
      newJ = j - 1;
    }
    if (newI != -1 && newJ != -1) {
      board.prevMovedCell = board.cells[i][j].image;
      Cell temp = new Cell(board.cells[newI][newJ].image, board.cells[newI][newJ].homePos, new PVector(i, j));
      board.cells[newI][newJ] = new Cell(board.cells[i][j].image, board.cells[i][j].homePos, new PVector(newI, newJ));
      board.cells[i][j] = new Cell(temp.image, temp.homePos, temp.curPos);      
      if (currentStatus == GameStatus.NOT_STARTED) {
        currentStatus = GameStatus.PLAYING;
        startTime = millis();
      }
      if (currentStatus == GameStatus.PLAYING) {
        moves++;
        board.checkSolved();
      } else if (currentStatus == GameStatus.SHUFFLING) {
        board.shuffleCount++;
      }
    }
  }
}
