char board[][];
char players[] = {'X', 'O'};
char currentPlayer, winner;
int rows, cols, scl;
ArrayList<int[]> available;
boolean gameOver;

void nextTurn() {
  if (available.size() == 0) {
    println("Draw");
    gameOver = true;
    return;
  }

  int index = floor(random(available.size()));
  int spot[] = available.remove(index);
  int i = spot[0];
  int j = spot[1];
  board[i][j] = currentPlayer;
  currentPlayer = currentPlayer == players[0] ? players[1] : players[0];
}

void checkWinner() {
  winner = ' ';

  // Horizontal
  for (int i = 0; i < rows; i++) {
    if (board[i][0] == board[i][1] & board[i][1] == board[i][2] & board[i][0] != ' ') {
      winner = board[i][0];
      return;
    }
  }

  // Vertical
  for (int j = 0; j < cols; j++) {
    if (board[0][j] == board[1][j] & board[1][j] == board[2][j] & board[0][j] != ' ') {
      winner = board[0][j];
      return;
    }
  }

  // Diagonals
  if (board[0][0] == board[1][1] & board[1][1] == board[2][2] & board[0][0] != ' ') {
    winner = board[0][0];
    return;
  }
  if (board[2][0] == board[1][1] & board[1][1] == board[0][2] & board[2][0] != ' ') {
    winner = board[2][0];
    return;
  }
}

void newGame() {
  currentPlayer = random(1) < 0.5 ? players[0] : players[1];
  board = new char[rows][cols];
  available = new ArrayList<int[]>();
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      int spot[] = {i, j};
      available.add(spot);
    }
  }
  winner = ' ';
  gameOver = false;
}

void settings() {
  size(400, 400);
}

void setup() {
  rows = 3;
  cols = 3;
  scl = width / rows;
  newGame();
  frameRate(5);
}

void draw() {
  background(255);

  stroke(0);
  for (int i = 1; i < rows; i++) {
    line(0, i * scl, width, i * scl);
  }
  for (int j = 1; j < cols; j++) {
    line(j * scl, 0, j * scl, height);
  }  

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      int x = j * scl;
      int y = i * scl;
      char spot = board[i][j];
      if (spot == players[0]) {
        line(x + 20, y + 20, x + scl - 20, y + scl - 20);
        line(x + scl - 20, y + 20, x + 20, y + scl - 20);
      } else if (spot == players[1]) {
        ellipse(x + scl / 2, y + scl / 2, scl - 20, scl - 20);
      }
    }
  }

  if (!gameOver) {   
    nextTurn();
    checkWinner();

    if (winner == players[0] | winner == players[1]) {
      println(winner + " won");
      gameOver = true;
    }
  }
}

void keyPressed() {
  if (key == ' ' & gameOver) {
    newGame();
  }
}