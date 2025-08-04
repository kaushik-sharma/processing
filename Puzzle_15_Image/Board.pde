class Board {
  Cell[][] cells;
  PImage prevMovedCell;
  int shuffleCount;

  Board() {
    this.cells = new Cell[grid][grid];
    this.prevMovedCell = null;
    this.shuffleCount = 0;

    for (int i = 0; i < grid; i++) {
      for (int j = 0; j < grid; j++) {
        PImage tempImage = createImage(scl, scl, RGB);
        int tempIndex = 0;
        for (int k = 0; k < scl; k++) {
          for (int l = 0; l < scl; l++) {
            int index = (l + image.width * k) + (j * scl) + (i * image.width * scl);
            tempImage.pixels[tempIndex++] = image.pixels[index];
          }
        }
        if (i == grid - 1 && j == grid - 1) {
          tempImage = null;
        }
        PVector pos = new PVector(i, j);
        this.cells[i][j] = new Cell(tempImage, pos, pos);
      }
    }
  }

  void show() {
    for (int i = 0; i < grid; i++) {
      for (int j = 0; j < grid; j++) {
        this.cells[i][j].show();
      }
    }

    strokeWeight(offset);
    stroke(0);
    for (int i = 0; i < grid + 1; i++) {
      line(0, i * scl, width, i * scl);
    }
    for (int j = 0; j < grid + 1; j++) {
      line(j * scl, 0, j * scl, height);
    }
  }

  ArrayList<int[]> getPossibleMoves() {
    ArrayList<int[]> list = new ArrayList<int[]>();
    for (int i = 0; i < grid; i++) {
      for (int j = 0; j < grid; j++) {
        if (this.cells[i][j].image == null) {
          if (i - 1 >= 0 && this.cells[i - 1][j].image != this.prevMovedCell) {
            list.add(new int[] {i - 1, j});
          }
          if (j + 1 < grid && this.cells[i][j + 1].image != this.prevMovedCell) {
            list.add(new int[] {i, j + 1});
          }
          if (i + 1 < grid && this.cells[i + 1][j].image != this.prevMovedCell) {
            list.add(new int[] {i + 1, j});
          }
          if (j - 1 >= 0 && this.cells[i][j - 1].image != this.prevMovedCell) {
            list.add(new int[] {i, j - 1});
          }
          return list;
        }
      }
    }
    return list;
  }

  void shuffleBoard() {
    if (this.shuffleCount == 100) {
      this.shuffleCount = 0;
      currentStatus = GameStatus.NOT_STARTED;
      frameRate(60);
      return;
    }

    frameRate(10);
    ArrayList<int[]> list = getPossibleMoves();
    if (list.size() > 0) {
      int rnd = floor(random(list.size()));
      int i = list.get(rnd)[0];
      int j = list.get(rnd)[1];
      this.cells[i][j].move();
    }
  }

  void checkSolved() {
    for (int i = 0; i < grid; i++) {
      for (int j = 0; j < grid; j++) {
        if (this.cells[i][j].homePos.x != this.cells[i][j].curPos.x
          || this.cells[i][j].homePos.y != this.cells[i][j].curPos.y) {
          return;
        }
      }
    }
    currentStatus = GameStatus.SOLVED;
  }
}
