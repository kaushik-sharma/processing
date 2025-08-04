int rows, cols, scl;
String[][] text;
boolean[][] selected;
color[][] c;
String curText;
boolean xWon, oWon, draw;

void newGame() {
  text = new String[rows][cols];
  selected = new boolean[rows][cols];
  curText = "X";
  xWon = oWon = draw = false;
  c = new color[rows][cols];
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      c[i][j] = color(random(255), random(255), random(255));
    }
  }
}

void settings() {
  size(800, 400);
}

void setup() {
  rows = cols = 3;
  scl = width / 2 / cols;
  newGame();
}

void draw() {
  background(255);

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      int x = j * scl;
      int y = i * scl;
      noStroke();
      fill(c[i][j]);
      rect(x, y, scl, scl, 20);
      if (selected[i][j]) {
        fill(0);
        textSize(scl * 0.75);
        textAlign(CENTER, CENTER);
        text(text[i][j] + "", x, y, scl, scl);
      }
      if (!gameWon() & !gameDraw()) {
        if (mousePressed & mouseX > x & mouseX < x + scl
          & mouseY > y & mouseY < y + scl & !selected[i][j]) {
          selected[i][j] = true;
          text[i][j] = curText;
          curText = curText == "X" ? "0" : "X";
        }
      }
    }
  }

  pushMatrix();
  translate(width / 2, 0);
  fill(0);
  textSize(scl / 5);
  textAlign(TOP, TOP);
  if (xWon)
    text("X Won", 0, 0);
  else if (oWon)
    text("O Won", 0, 0);
  else if (draw)
    text("Draw", 0, 0);
  text("Press space for new game", 0, scl * 2);
  popMatrix();
}

void keyPressed() {
  if (key == ' ') { 
    newGame();
  }
}

boolean gameWon() {
  // Check rows
  for (int i = 0; i < rows; i++) {
    if (text[0][i] != "" & text[1][i] != "" & text[2][i] != "") {
      if (text[0][i] == "X" & text[1][i] == "X" & text[2][i] == "X") {
        xWon();
        return true;
      }
      if (text[0][i] == "0" & text[1][i] == "0" & text[2][i] == "0") {
        oWon();
        return true;
      }
    }
  }

  // Check cols
  for (int i = 0; i < cols; i++) {
    if (text[i][0] != "" & text[i][1] != "" & text[i][2] != "") {
      if (text[i][0] == "X" & text[i][1] == "X" & text[i][2] == "X") {  
        xWon();
        return true;
      }
      if (text[i][0] == "0" & text[i][1] == "0" & text[i][2] == "0") {
        oWon();
        return true;
      }
    }
  }

  // Check diagonals
  if (text[0][0] != "" & text[1][1] != "" & text[2][2] != "") {
    if (text[0][0] == "X" & text[1][1] == "X" & text[2][2] == "X") {
      xWon();
      return true;
    }
    if (text[0][0] == "0" & text[1][1] == "0" & text[2][2] == "0") {
      oWon();
      return true;
    }
  }

  if (text[0][2] != "" & text[1][1] != "" & text[2][0] != "") {
    if (text[0][2] == "X" & text[1][1] == "X" & text[2][0] == "X") {
      xWon();
      return true;
    }
    if (text[0][2] == "0" & text[1][1] == "0" & text[2][0] == "0") {
      oWon();
      return true;
    }
  }

  return false;
}

boolean gameDraw() {
  boolean foundSpot = false;
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      if (!selected[i][j]) {
        foundSpot = true;
        break;
      }
    }
    if (foundSpot) {
      break;
    }
  }
  draw = !foundSpot;
  return !foundSpot;
}

void xWon() {
  if (!xWon) {
    xWon = true;
  }
}

void oWon() {
  if (!oWon) {
    oWon = true;
  }
}
