int ballRadius;
float ballX;
float ballY;
color ballColor;
boolean ballFalling;

int score;
boolean gameLost;

void setup() {
  size (900, 600);
  newGame();
}

void draw() {
  background(0);

  drawBar();
  drawBall();

  noStroke();
  fill(255);
  textSize(24);
  textAlign(CORNER);
  text("Score: " + score, 10, 30);

  if (gameLost) {
    noStroke();
    fill(255);
    textSize(48);
    textAlign(CENTER);
    text("Game Over!!!", width / 2, height / 2 - 50);
  }

  if (ballFalling) {
    if (ballY != height * 0.9 - ballRadius) {
      ballY += 3;
    } else {
      gameLost = true;
      ballFalling = false;
    }
  }
}

void newGame() {
  ballRadius = 40;
  ballX = random(40, width - 40);
  ballY = 80;
  ballColor = color(random(255), random(255), random(255));
  ballFalling = false;
  score = 0;
  gameLost = false;
}

void ballReset() {
  ballX = random(40, width - 40);
  ballY = 80;
  ballFalling = false;
}

void drawBar() {
  noStroke();
  fill(51);
  rect(0, height * 0.9, width, height * 0.1);
}

void drawBall() {
  noStroke();
  fill(ballColor);
  ellipse(ballX, ballY, ballRadius * 2, ballRadius * 2);
}

void mousePressed() {
  float d = dist(mouseX, mouseY, ballX, ballY);
  if (d <= ballRadius) {
    if (!ballFalling) {
      ballFalling = true;
    } else {
      score++;
      ballReset();
    }
  }
}

void keyPressed() {
  if (key == 'n' || key == 'N') {
    newGame();
  }
}