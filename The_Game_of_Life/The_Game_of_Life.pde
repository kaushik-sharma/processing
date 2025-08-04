Cell cells[][], next[][];
int rows, cols, scl;

void setup() {
  size(800, 500);

  scl = 10;
  rows = height / scl;
  cols = width / scl;
  cells = new Cell[rows][cols];
  next = new Cell[rows][cols];

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      int x = j * scl;
      int y = i * scl;
      cells[i][j] = new Cell(x, y);
      next[i][j] = new Cell(x, y);
    }
  }
}

void draw() {  
  background(0);

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      cells[i][j].show();
    }
  }

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      int count = countLiveNeighbors(i, j);
      if (cells[i][j].alive && count < 2) {
        next[i][j].alive = false;
      } else if (cells[i][j].alive && (count == 2 || count == 3)) {
        next[i][j].alive = true;
      } else if (cells[i][j].alive && count > 3) {
        next[i][j].alive = false;
      } else if (!cells[i][j].alive && count == 3) {
        next[i][j].alive = true;
      }
    }
  }

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      cells[i][j] = new Cell(next[i][j]);
    }
  }
}

int countLiveNeighbors(int i, int j) {
  int count = 0;
  for (int a = i - 1; a <= i + 1; a++) {
    for (int b = j - 1; b <= j + 1; b++) {
      if (a != i || b != j) {
        if (cells[(a + rows) % rows][(b + cols) % cols].alive) {
          count++;
        }
      }
    }
  }
  return count;
}
