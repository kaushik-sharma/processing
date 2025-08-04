Ball ball = new Ball();
ArrayList<Obstacle> obstacles = new ArrayList<Obstacle>();

int totalObstacles = 10;
float speed = 8;
float ObstaclePos;
int score;

void setup() {
  size(1200, 600);
  newGame();
}

void draw() {
  background(255);
  ball.show();
  for (int i = obstacles.size() - 1; i >= 0; i--) {
    Obstacle o = obstacles.get(i);
    o.show();
    if (!gameOver()) {
      o.update();
    }
  }
  if (!gameOver()) {
    if ((keyPressed && key == ' ') || bounce()) {
      ball.posY -= 8;
    } else if (ball.posY != height - ball.r) {
      ball.posY += 2;
    }
    circulate();
  }
  //drawLines();
  if (keyPressed && key == 'n') {
    newGame();
  }
  fill(0);
  textSize(24);
  textAlign(CORNER);
  text("Score: " + score, 10, 30);
}

boolean bounce() {
  for (int i = obstacles.size() - 1; i >= 0; ) {
    Obstacle o = obstacles.get(i);
    float d = dist(ball.posX, ball.posY, o.posX, o.posY);
    if (d <= 200) {
      return true;
    } else {
      i--;
    }
  }
  return false;
}

boolean gameOver() {
  for (int i = obstacles.size() - 1; i >= 0; i--) {
    Obstacle o = obstacles.get(i);
    float d = dist(ball.posX, ball.posY, o.posX, o.posY);
    if (d <= ball.r + o.r) {
      fill(0);
      textSize(32);
      textAlign(CENTER);
      text("Game Over!", width / 2, height / 2);
      return true;
    }
  }
  return false;
}

void circulate() {
  for (int i = obstacles.size() - 1; i >= 0; i--) {
    Obstacle o = obstacles.get(i);
    if (o.posX < -100) {
      score += 8;
      obstacles.remove(i);
      Obstacle ob = obstacles.get(obstacles.size() - 1);
      ObstaclePos = ob.posX + random(500, 1000);
      obstacles.add(new Obstacle());
    }
  }
}

void drawLines() {
  for (int i = obstacles.size() - 1; i >= 0; i--) {
    Obstacle o = obstacles.get(i);
    float d = dist(ball.posX, ball.posY, o.posX, o.posY);
    if (d < 400) {
      stroke(255, 0, 0);
    } else { 
      stroke(0, 255, 0);
    }
    line(ball.posX, ball.posY, o.posX, o.posY);
  }
}

void newGame() {
  score = 0;
  obstacles.clear();
  for (int i = 0; i < totalObstacles; i++) {
    if (i == 0) { 
      ObstaclePos = width + 100;
    } else { 
      Obstacle o = obstacles.get(obstacles.size() - 1);
      ObstaclePos = o.posX + random(500, 1000);
    }
    obstacles.add(new Obstacle());
  }
}