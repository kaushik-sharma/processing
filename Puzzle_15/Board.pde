class Board {
  Cell[][] cells;
  color c;
  int prevMovedCellValue;
  int shuffleCount;

  Board() {
    this.cells = new Cell[grid][grid];
    int value = 1;
    for (int i = 0; i < grid; i++) {
      for (int j = 0; j < grid; j++) {
        PVector gridPos = new PVector(i, j);
        boolean filled = (i + j) % 2 == 0;
        this.cells[i][j] = new Cell(value, gridPos, filled);
        value = (value + 1) % (grid * grid);
      }
    }
    this.c = color(random(256), random(256), random(256));
    this.prevMovedCellValue = -1;
    this.shuffleCount = 0;
  }

  int getCellValue(int i, int j) {
    return this.cells[i][j].getValue();
  }

  boolean getCellFilled(int i, int j) {
    return this.cells[i][j].getFilled();
  }

  void show() {
    for (int i = 0; i < grid; i++) {
      for (int j = 0; j < grid; j++) {
        this.cells[i][j].show();
      }
    }
  }

  void moveCell(int i, int j) {
    this.cells[i][j].move();
  }

  ArrayList<int[]> getPossibleMoves() {
    ArrayList<int[]> list = new ArrayList<int[]>();
    for (int i = 0; i < grid; i++) {
      for (int j = 0; j < grid; j++) {
        if (this.cells[i][j].value == 0) {
          if (i - 1 >= 0 && this.cells[i - 1][j].value != this.prevMovedCellValue) {
            list.add(new int[] {i - 1, j});
          }
          if (j + 1 < grid && this.cells[i][j + 1].value != this.prevMovedCellValue) {
            list.add(new int[] {i, j + 1});
          }
          if (i + 1 < grid && this.cells[i + 1][j].value != this.prevMovedCellValue) {
            list.add(new int[] {i + 1, j});
          }
          if (j - 1 >= 0 && this.cells[i][j - 1].value != this.prevMovedCellValue) {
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

    frameRate(5);

    ArrayList<int[]> list = getPossibleMoves();
    if (list.size() > 0) {
      int rnd = floor(random(list.size()));
      int i = list.get(rnd)[0];
      int j = list.get(rnd)[1];
      board.moveCell(i, j);
    }
  }

  void solve() {//
    // 1. Get all possible moves (excluding previous moved block)
    // 2. Give a score to each possible move based on how many blocks are in their correct positions
    // 3. Select the one with highest score (select randomly in case of equal scores) and move it
    // 4. Repeat the above steps untill board is solved

    frameRate(5);

    // 1
    ArrayList<int[]> list = getPossibleMoves();

    // 2
    ArrayList<Integer> scores = new ArrayList<Integer>();
    for (int[] item : list) {
      Board tempBoard = board;
      tempBoard.moveCell(item[0], item[1]);
      int count = 0;
      int value = 1;
      for (int i = 0; i < grid; i++) {
        for (int j = 0; j < grid; j++) {
          if (tempBoard.getCellValue(i, j) == value) {
            count++;
          }
          value = (value + 1) % (grid * grid);
        }
      }
      scores.add(count);
    }

    // 3
    int max = scores.get(0);
    for (int i = 0; i < scores.size(); i++) {
      if (scores.get(i) > max) {
        max = scores.get(i);
      }
    }
    ArrayList<Integer> temp = new ArrayList<Integer>();
    for (int i = 0; i < scores.size(); i++) {
      if (max == scores.get(i)) {
        temp.add(i);
      }
    }
    int rnd = floor(random(temp.size()));
    int i = list.get(temp.get(rnd))[0];
    int j = list.get(temp.get(rnd))[1];
    board.moveCell(i, j);
  }

  void checkSolved() {
    int value = 1;
    for (int i = 0; i < grid; i++) {
      for (int j = 0; j < grid; j++) {
        if (board.getCellValue(i, j) != value) {
          return;
        }
        value = (value + 1) % (grid * grid);
      }
    }
    currentStatus = GameStatus.SOLVED;
    frameRate(60);
  }
}
