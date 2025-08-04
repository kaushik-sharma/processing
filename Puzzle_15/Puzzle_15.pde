int grid = 4;
int scl;
Board board;

int moves;
int timeElapsed;
int startTime;

enum GameStatus {
  NOT_STARTED, 
    PLAYING, 
    SOLVED, 
    SHUFFLING, 
    SOLVING
}
GameStatus currentStatus;

void settings() {
  int size = 600;
  scl = size / grid;
  int w = grid * scl;
  int h = grid * scl + scl;
  size(w, h);
}

void setup() {
  board = new Board();
  resetStats();
  currentStatus = GameStatus.NOT_STARTED;
}

void draw() {
  background(255);

  fill(0);
  textFont(createFont("Comic Sans MS", scl / 4));
  textAlign(LEFT);
  text("Moves: " + moves, 0, 0, scl * 2, scl);
  textAlign(RIGHT);
  text("Time: " + timeElapsed, width - scl * 2, 0, scl * 2, scl);

  board.show();

  if (currentStatus == GameStatus.PLAYING) {
    timeElapsed = (millis() - startTime) / 1000;
  } else if (currentStatus == GameStatus.SOLVED) {
    showMessage("Solved!");
  } else if (currentStatus == GameStatus.SHUFFLING) {
    showMessage("Shuffling");
    board.shuffleBoard();
  } else if (currentStatus == GameStatus.SOLVING) {
    showMessage("Solving");
    board.solve();
  }
}

void showMessage(String message) {
  pushMatrix();
  translate(0, scl);
  noStroke();
  fill(255, 150);
  rect(0, 0, width, height);
  fill(0);
  textAlign(CENTER, CENTER);
  textFont(createFont("Comic Sans MS", scl / 2));
  text(message, 0, 0, width, height - scl);
  popMatrix();
}

void resetStats() {
  moves = 0;
  timeElapsed = 0;
}

void mousePressed() {
  if (currentStatus == GameStatus.NOT_STARTED || currentStatus == GameStatus.PLAYING) {
    if (mouseButton == LEFT) {
      int i = floor((float) (mouseY - scl) / scl);
      int j = floor((float) mouseX / scl);
      if (i >= 0 && i < grid && j >= 0 && j < grid) {
        board.moveCell(i, j);
      }
    }
  }
}

void keyPressed() {
  if (currentStatus != GameStatus.SHUFFLING && currentStatus != GameStatus.SOLVING) {
    if (key == ' ') {
      resetStats();
      currentStatus = GameStatus.SHUFFLING;
    } else if (key == 's') {
      resetStats();
      currentStatus = GameStatus.SOLVING;
    }
  }
}
