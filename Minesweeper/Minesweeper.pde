Cell[][] cells;
int rows;
int cols;
int scl;
int difficulty;
int mines;
int flags;
int currentFlags;
boolean gameWon;
boolean gameLost;
int startTime;
boolean startGame;

void settings() {
  // 1 - Easy, 2 - Medium, 3 - Hard
  difficulty = 1;
  if (difficulty == 1) {
    rows = 8;
    cols = 10;
    scl = 50;
    mines = 10;
    flags = 10;
    currentFlags = 10;
  } else if (difficulty == 2) {
    rows = 14;
    cols = 18;
    scl = 40;
    mines = 40;
    flags = 40;
    currentFlags = 40;
  } else if (difficulty == 3) {
    rows = 20;
    cols = 24;
    scl = 32;
    mines = 99;
    flags = 99;
    currentFlags = 99;
  }
  int w = cols * scl;
  int h = rows * scl;
  size(w, h + scl);
}

void setup() {
  newGame();
}

void draw() {
  background(255);

  pushMatrix();
  translate(0, scl);

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      cells[i][j].show();
    }
  }

  gameWon = gameWon();

  if (gameWon || gameLost) {
    noStroke();
    fill(255, 127);
    rect(0, 0, width, height);
    fill(0);
    textSize(scl);
    textAlign(CENTER, CENTER);
    if (gameWon)
      text("Game Won", 0, 0, width, height - scl);
    else if (gameLost)
      text("Game Lost", 0, 0, width, height - scl);
  }

  popMatrix();

  fill(0);
  textSize(scl * 0.25);
  textAlign(LEFT);
  text("Mines: " + mines + "\nFlags: " + currentFlags, 0, 0, scl * 2, scl * 2);
  textAlign(RIGHT);
  if (startGame) {
    int time = constrain((millis() - startTime) / 1000, 0, 999);    
    if (time >= 0 && time < 10)
      text("Time: 00" + time, width - scl * 2, 0, scl * 2, scl * 2);
    else if (time >= 10 && time < 100)
      text("Time: 0" + time, width - scl * 2, 0, scl * 2, scl * 2);
    else if (time >= 100)
      text("Time: " + time, width - scl * 2, 0, scl * 2, scl * 2);
  } else {
    text("Time: 000", width - scl * 2, 0, scl * 2, scl * 2);
  }
}

void newGame() {
  cells = new Cell[rows][cols];
  color color1 = color(random(127), random(127), random(127));
  color color2 = color(random(128, 255), random(128, 255), random(128, 255));
  int colorFlip = 0;
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      int x = j * scl;
      int y = i * scl;
      cells[i][j] = new Cell(x, y, color1, color2, colorFlip++ + i);
    }
  }
  setMines(mines);
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      if (!cells[i][j].mine)
        cells[i][j].neighborMines = countNeighborMines(i, j);
    }
  }
  gameWon = false;
  gameLost = false;
  currentFlags = flags;
  startGame = false;
}

void mousePressed() {
  if (!gameWon && !gameLost) {
    if (mouseButton == LEFT) {
      if (!startGame) {
        removeAllFlags();
        startGame = true;
        startTime = millis();
      }
      for (int i = 0; i < rows; i++)
        for (int j = 0; j < cols; j++)
          if (mouseX / scl == j && mouseY / scl - 1 == i)
            if (!cells[i][j].flag)
              reveal(i, j);
    } else if (mouseButton == RIGHT) {
      for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
          if (mouseX / scl == j && mouseY / scl - 1 == i) {
            if (!cells[i][j].revealed) {
              if (!cells[i][j].flag && currentFlags > 0) {
                cells[i][j].flag = true;
                currentFlags--;
              } else if (cells[i][j].flag) {
                cells[i][j].flag = false;
                currentFlags++;
              }
            }
          }
        }
      }
    }
  }
}

void keyPressed() {
  if (key == ' ')
    newGame();
}

boolean gameWon() {
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      if (!cells[i][j].revealed && !cells[i][j].mine)
        return false;
    }
  }
  return true;
}

void setMines(int mines) {
  ArrayList<int[][]> options = new ArrayList<int[][]>();
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      int[][] a = new int[1][2];
      a[0][0] = i;
      a[0][1] = j;
      options.add(a);
    }
  }

  for (int n = 0; n < mines; n++) {
    int index = floor(random(options.size()));
    int[][] choice = options.get(index);
    int i = choice[0][0];
    int j = choice[0][1];
    options.remove(index);
    cells[i][j].mine = true;
  }
}

int countNeighborMines(int i, int j) {
  int count = 0;
  for (int a = i - 1; a <= i + 1; a++) {
    for (int b = j - 1; b <= j + 1; b++) {
      if ((a >= 0 && a < rows) && (b >= 0 && b < cols) && (a != i || b != j))
        if (cells[a][b].mine)
          count++;
    }
  }
  return count;
}

void revealMines() {
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      if (cells[i][j].mine) {
        cells[i][j].revealed = true;
        if (cells[i][j].flag) {
          cells[i][j].flag = false;
          currentFlags++;
        }
      }
    }
  }
}

void removeAllFlags() {
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      if (cells[i][j].flag) {
        cells[i][j].flag = false;
        currentFlags++;
      }
    }
  }
}

void reveal(int i, int j) {
  if (!cells[i][j].flag)
    cells[i][j].revealed = true;
  if (cells[i][j].mine) {
    gameLost = true;
    revealMines();
    return;
  }
  if (cells[i][j].neighborMines == 0)
    floodFill(i, j);
}

void floodFill(int i, int j) {
  for (int a = i - 1; a <= i + 1; a++) {
    for (int b = j - 1; b <= j + 1; b++) {
      if ((a >= 0 && a < rows) && (b >= 0 && b < cols) && (a != i || b != j))
        if (!cells[a][b].revealed && !cells[a][b].mine)
          reveal(a, b);
    }
  }
}
