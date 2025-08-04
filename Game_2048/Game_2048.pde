int[][] board;
int rows;
int cols;
int scl; 
int pad;
int score;
int highScore;
int target;
boolean moveUp;
boolean moveRight; 
boolean moveDown;
boolean moveLeft; 
boolean spotsAvailable;
boolean gameWon;
boolean gameContinue;
boolean gameOver;

void setup() {
  size(500, 500);
  rows = cols = 4;
  scl = 400 / rows;
  pad = 20;
  target = 2048;
  newGame();
}

void draw() {
  background(255);

  noStroke();
  fill(165, 136, 105);
  rect(0, 0, width, height);

  for (int i = 0; i < board.length; i++) {
    for (int j = 0; j < board.length; j++) {
      int x = pad + (pad + scl) * i;
      int y = pad + (pad + scl) * j;
      noStroke();
      fill(234, 192, 134);
      rect(x, y, scl, scl, 5);
      if (board[i][j] > 0) {
        float c = log(board[i][j]) / log(2);
        noStroke();
        fill(255, 255 / c, 0);
        rect(x, y, scl, scl, 5);
        if (board[i][j] <= 4)
          fill(0);
        else
          fill(255);
        textSize(40);
        textFont(createFont("Courier Bold", 40));
        textAlign(CENTER);
        text("" + board[i][j], x, y + 22, scl, scl);
      }
      if (board[i][j] == target)
        gameWon = true;
    }
  }

  fill(0);
  textSize(14);
  textFont(createFont("Courier", 14));
  textAlign(LEFT);
  text("Score: " + score, pad, 15);
  textAlign(RIGHT);
  text("Best: " + highScore, width - pad, 15);

  highScore = score > highScore ? score: highScore;

  if (gameWon && !gameContinue) {
    noStroke();
    fill(255, 150);
    rect(0, 0, width, height);
    fill(0);
    textSize(20);
    textAlign(CENTER);
    textFont(createFont("Courier", 20));
    text("You Won", width / 2, height / 2);
    text("Press space to continue", width / 2, height / 2 + 20);
  } else if (gameOver) {
    noStroke();
    fill(255, 150);
    rect(0, 0, width, height);
    fill(0);
    textSize(20);
    textAlign(CENTER);
    textFont(createFont("Courier", 20));
    text("Game Over", width / 2, height / 2);
    text("Press space to restart", width / 2, height / 2 + 20);
  }

  gameOver = (!moveUp && !moveRight && !moveDown && !moveLeft) | !spotsAvailable;
}

void newGame() {
  board = new int[rows][cols];
  spawn(2);
  score = 0;
  moveUp = true;
  moveRight = true;
  moveDown = true;
  moveLeft = true;
  spotsAvailable = true;
  gameWon = false;
  gameContinue = false;
  gameOver = false;
}

void spawn(int n) {
  ArrayList<Integer> x = new ArrayList<Integer>();
  ArrayList<Integer> y = new ArrayList<Integer>();
  for (int i = 0; i < board.length; i++) { //i == rows
    for (int j = 0; j < board.length; j++) { //j == cols
      if (board[i][j] == 0) {
        x.add(i);
        y.add(j);
      }
    }
  }
  if (x.size() == 0) {
    spotsAvailable = false;
  } else {
    for (int i = 0; i < n; i++) {
      int pos = floor(random(x.size()));
      int a = x.get(pos);
      int b = y.get(pos);
      board[a][b] = random(1) < 0.9 ? 2 : 4;
      x.remove(pos);
      y.remove(pos);
    }
  }
}

void moveUp() {
  boolean shifted = false;
  boolean combined = false;
  int[] col = new int[rows];
  for (int j = 0; j < board.length; j++) {
    for (int i = 0; i < board.length; i++) {
      col[i] = board[j][i];
    }
    shiftUp(col);
    for (int i = 0; i < board.length; i++) {
      if (board[j][i] != col[i]) {
        board[j][i] = col[i];
        shifted = true;
      }
    }
    combineUp(col);
    for (int i = 0; i < board.length; i++) {
      if (board[j][i] != col[i]) {
        board[j][i] = col[i];
        combined = true;
      }
    }
    shiftUp(col);
    for (int i = 0; i < board.length; i++) {
      if (board[j][i] != col[i]) {
        board[j][i] = col[i];
        shifted = true;
      }
    }
  }
  if (shifted | combined) {
    spawn(1);
    moveUp = true;
    moveRight = true;
    moveDown = true;
    moveLeft = true;
  }
  if (!shifted && !combined) {
    moveUp = false;
  }
}

void shiftUp(int[] col) {
  int[] newCol = new int[rows];
  int index = 0;
  for (int i = 0; i < board.length; i++) {
    if (col[i] > 0) {
      newCol[index++] = col[i];
    }
  }
  for (int i = 0; i < board.length; i++) {
    col[i] = newCol[i];
  }
}

void combineUp(int[] col) {
  for (int i = 0; i < board.length - 1; i++) {
    if (col[i] == col[i + 1] && col[i] != 0 && col[i + 1] != 0) {
      col[i] += col[i + 1]; 
      col[i + 1] = 0;
      score += col[i];
    }
  }
}

void moveRight() {
  boolean shifted = false;
  boolean combined = false;
  int[] row = new int[cols];
  for (int i = 0; i < board.length; i++) {
    for (int j = 0; j < board.length; j++) {
      row[j] = board[j][i];
    }
    shiftRight(row);
    for (int j = 0; j < board.length; j++) {
      if (board[j][i] != row[j]) {
        board[j][i] = row[j];
        shifted = true;
      }
    }
    combineRight(row);
    for (int j = 0; j < board.length; j++) {
      if (board[j][i] != row[j]) {
        board[j][i] = row[j];
        combined = true;
      }
    }
    shiftRight(row);
    for (int j = 0; j < board.length; j++) {
      if (board[j][i] != row[j]) {
        board[j][i] = row[j];
        shifted = true;
      }
    }
  }
  if (shifted | combined) {
    spawn(1);
    moveUp = moveRight = moveDown = moveLeft = true;
  }
  if (!shifted && !combined) {
    moveRight = false;
  }
}

void shiftRight(int[] row) {
  int[] newRow = new int[cols];
  int index = board.length - 1;
  for (int j = board.length - 1; j >= 0; j--) {
    if (row[j] > 0) {
      newRow[index--] = row[j];
    }
  }
  for (int j = 0; j < board.length; j++) {
    row[j] = newRow[j];
  }
}

void combineRight(int[] row) {
  for (int i = board.length - 1; i > 0; i--) {
    if (row[i] == row[i - 1] && row[i] != 0 && row[i - 1] != 0) {
      row[i] += row[i - 1];
      row[i - 1] = 0;
      score += row[i];
    }
  }
}

void moveDown() {
  boolean shifted = false;
  boolean combined = false;
  int[] col = new int[rows];
  for (int j = 0; j < board.length; j++) {
    for (int i = 0; i < board.length; i++) {
      col[i] = board[j][i];
    }
    shiftDown(col);
    for (int i = 0; i < board.length; i++) {
      if (board[j][i] != col[i]) {
        board[j][i] = col[i];
        shifted = true;
      }
    }
    combineDown(col);
    for (int i = 0; i < board.length - 1; i++) {
      if (board[j][i] != col[i]) {
        board[j][i] = col[i];
        combined = true;
      }
    }
    shiftDown(col);
    for (int i = 0; i < board.length; i++) {
      if (board[j][i] != col[i]) {
        board[j][i] = col[i];
        shifted = true;
      }
    }
  }
  if (shifted | combined) {
    spawn(1);
    moveUp = moveRight = moveDown = moveLeft = true;
  }
  if (!shifted && !combined) {
    moveDown = false;
  }
}

void shiftDown(int[] col) {
  int[] newCol = new int[rows];
  int index = board.length - 1;
  for (int i = board.length - 1; i >= 0; i--) {
    if (col[i] > 0) {
      newCol[index--] = col[i];
    }
  }
  for (int i = 0; i < board.length; i++) {
    col[i] = newCol[i];
  }
}

void combineDown(int[] col) {
  for (int i = board.length - 1; i > 0; i--) {
    if (col[i] == col[i - 1] && col[i] != 0 && col[i - 1] != 0) {
      col[i] += col[i - 1];
      col[i - 1] = 0;
      score += col[i];
    }
  }
}

void moveLeft() {
  boolean shifted = false;
  boolean combined = false;
  int[] row = new int[cols];
  for (int i = 0; i < board.length; i++) {
    for (int j = 0; j < board.length; j++) {
      row[j] = board[j][i];
    }
    shiftLeft(row);
    for (int j = 0; j < board.length; j++) {
      if (board[j][i] != row[j]) {
        board[j][i] = row[j];
        shifted = true;
      }
    }
    combineLeft(row);
    for (int j = 0; j < board.length; j++) {
      if (board[j][i] != row[j]) {
        board[j][i] = row[j];
        combined = true;
      }
    }
    shiftLeft(row);
    for (int j = 0; j < board.length; j++) {
      if (board[j][i] != row[j]) {
        board[j][i] = row[j];
        shifted = true;
      }
    }
  }
  if (shifted | combined) {
    spawn(1);
    moveUp = moveRight = moveDown = moveLeft = true;
  }
  if (!shifted && !combined) {
    moveLeft = false;
  }
}

void shiftLeft(int[] row) {
  int[] newRow = new int[cols];
  int index = 0;
  for (int j = 0; j < board.length; j++) {
    if (row[j] > 0) {
      newRow[index++] = row[j];
    }
  }
  for (int j = 0; j < board.length; j++) {
    row[j] = newRow[j];
  }
}

void combineLeft(int[] row) {
  for (int i = 0; i < board.length - 1; i++) {
    if (row[i] == row[i + 1] && row[i] != 0 && row[i + 1] != 0) {
      row[i] += row[i + 1];
      row[i + 1] = 0;
      score += row[i];
    }
  }
}

void keyPressed() {
  if (!gameOver) {
    if (keyCode == UP | key == 'w')
      moveUp();
    else if (keyCode == RIGHT | key == 'd')
      moveRight();
    else if (keyCode == DOWN | key == 's')
      moveDown();
    else if (keyCode == LEFT | key == 'a')
      moveLeft();
  }
  if (key == ' ') {
    if (gameWon && !gameContinue) {
      gameContinue = true;
    } else {
      newGame();
    }
  }
}
