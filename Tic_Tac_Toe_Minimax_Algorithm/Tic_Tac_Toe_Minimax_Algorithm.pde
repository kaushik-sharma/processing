int w;
int h;
char board[][] = {
  {' ', ' ', ' '}, 
  {' ', ' ', ' '}, 
  {' ', ' ', ' '}
};
char ai = 'X';
char human = 'O';
char currentPlayer;
char winner;

void setup() {
  size(400, 400);
  w = floor(width / 3);
  h = floor(height / 3);
  currentPlayer = ai;
  bestMove();
}

char checkWinner() {
  winner = ' ';

  // Horizontal
  for (int i = 0; i < 3; i++) {
    if (board[i][0] == board[i][1] & board[i][1] == board[i][2] & board[i][0] != ' ') {
      winner = board[i][0];
    }
  }

  // Vertical
  for (int j = 0; j < 3; j++) {
    if (board[0][j] == board[1][j] & board[1][j] == board[2][j] & board[0][j] != ' ') {
      winner = board[0][j];
    }
  }

  // Diagonals
  if (board[0][0] == board[1][1] & board[1][1] == board[2][2] & board[0][0] != ' ') {
    winner = board[0][0];
  }
  if (board[2][0] == board[1][1] & board[1][1] == board[0][2] & board[2][0] != ' ') {
    winner = board[2][0];
  }

  boolean openSpots = false;
  for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
      if (board[i][j] == ' ') {
        openSpots = true;
        break;
      }
    }
    if (openSpots) {
      break;
    }
  }

  if (winner == ' ' & !openSpots) {
    return 'T';
  } else {
    return winner;
  }
}

void mousePressed() {
  if (currentPlayer == human) {
    int i = floor(mouseY / h);
    int j = floor(mouseX / w);
    if (board[i][j] == ' ') {
      board[i][j] = human;
      currentPlayer = ai;
      bestMove();
    }
  }
}

void bestMove() {
  int bestScore = -999999;
  int move[] = new int[2];
  for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
      if (board[i][j] == ' ') {
        board[i][j] = ai;
        int score = minimax(board, 0, false);
        board[i][j] = ' ';
        if (score > bestScore) {
          bestScore = score;
          move[0] = i;
          move[1] = j;
        }
      }
    }
  }
  board[move[0]][move[1]] = ai;
  currentPlayer = human;
}

int scores(char result) {
  if (result == 'X') {
    return 1;
  } else if (result == 'O') {
    return -1;
  } else {
    return 0;
  }
}

int minimax(char board[][], int depth, boolean isMaximizing) {
  char result = checkWinner();
  if (result != ' ') {
    return scores(result);
  }

  if (isMaximizing) {
    int bestScore = -999999;
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (board[i][j] == ' ') {
          board[i][j] = ai;
          int score = minimax(board, depth + 1, false);
          board[i][j] = ' ';
          bestScore = max(score, bestScore);
        }
      }
    }
    return bestScore;
  } else {
    int bestScore = 999999;
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (board[i][j] == ' ') {
          board[i][j] = human;
          int score = minimax(board, depth + 1, true);
          board[i][j] = ' ';
          bestScore = min(score, bestScore);
        }
      }
    }
    return bestScore;
  }
}

void draw() {
  background(255);

  strokeWeight(4);
  for (int i = 1; i < 3; i++) {
    line(0, i * h, width, i * h);
  }
  for (int j = 1; j < 3; j++) {
    line(j * w, 0, j * w, height);
  }

  for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
      int x = w * j + w / 2;
      int y = h * i + h / 2;
      int offset = w / 4;
      char spot = board[i][j];
      if (spot == ai) {      
        line(x - offset, y - offset, x + offset, y + offset);
        line(x + offset, y - offset, x - offset, y + offset);
      } else if (spot == human) {        
        noFill();
        ellipse(x, y, w - offset, h - offset);
      }
    }
  }

  char result = checkWinner();
  if (result != ' ') {
    println(result);
    noLoop();
  }
}
