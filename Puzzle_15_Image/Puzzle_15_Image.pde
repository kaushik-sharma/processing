int size = 600;
int grid = 4;
int scl = size / grid;
int offset = 3;

PImage image;
Board board;
int moves;
int timeElapsed;
int startTime;
GameStatus currentStatus;

enum GameStatus {
  NOT_STARTED,
    PLAYING,
    SOLVED,
    SHUFFLING,
}

void settings() {
  size(size, size + 100);
}

void setup() {
  // Images have to be 600 x 600
  //image = loadImage("Untitled.jpg");
  image = loadImage("Image1.jpg");
  //image = loadImage("Image2.jpg");
  board = new Board();
  resetStats();
  currentStatus = GameStatus.NOT_STARTED;
}

void draw() {
  background(255);

  fill(0);
  textFont(createFont("Comic Sans MS", 25));
  textAlign(LEFT);
  text("Moves: " + moves, 0, 0, 300, 100);
  textAlign(RIGHT);
  text("Time: " + timeElapsed, width - 300, 0, 300, 100);

  translate(0, 100);

  board.show();

  if (currentStatus == GameStatus.PLAYING) {
    timeElapsed = (millis() - startTime) / 1000;
  } else if (currentStatus == GameStatus.SOLVED) {
    showMessage("Solved!");
  } else if (currentStatus == GameStatus.SHUFFLING) {
    showMessage("Shuffling...");
    board.shuffleBoard();
  }

  if (keyPressed && key == 'o' && currentStatus != GameStatus.SHUFFLING) {
    image(image, 0, -0.5 * offset, width, height - 100 + 0.5 * offset);
  }
}

void showMessage(String message) {
  noStroke();
  fill(255, 150);
  rect(0, 0, width, height - 100);
  fill(0);
  textAlign(CENTER, CENTER);
  textFont(createFont("Comic Sans MS", 50));
  text(message, 0, 0, width, height - 100);
}

void resetStats() {
  moves = 0;
  timeElapsed = 0;
}

void mousePressed() {
  if (currentStatus == GameStatus.NOT_STARTED || currentStatus == GameStatus.PLAYING) {
    if (mouseButton == LEFT) {
      int i = floor((float) (mouseY - 100) / scl);
      int j = floor((float) mouseX / scl);
      if (i >= 0 && i < grid && j >= 0 && j < grid) {
        board.cells[i][j].move();
      }
    }
  }
}

void keyPressed() {
  if (currentStatus != GameStatus.SHUFFLING) {
    if (key == ' ') {
      resetStats();
      currentStatus = GameStatus.SHUFFLING;
    }
  }
}
