Doodler doodler;
ArrayList<Obstacle> obstacles;
float posY;
boolean gameStart, gameOver, jump;
int totalObstacles, score, best, count;

void newGame() {
  doodler = new Doodler();
  obstacles = new ArrayList<Obstacle>();
  posY = height - 150;
  while (true) {
    float a = random(1);
    int n = a < 0.05 ? 0 : a < 0.75 ? 1 : 2;
    for (int j = 0; j < n; j++) {
      obstacles.add(new Obstacle());
      if (obstacles.size() == totalObstacles)
        break;
    }
    posY -= random(50, 80);
    if (obstacles.size() == totalObstacles)
      break;
  }
  gameStart = gameOver = jump = false;
  score = count = 0;
}

void setup() {
  size(500, 650);
  totalObstacles = 20;
  newGame();
}

void draw() {
  background(255);
  int scl = 8;
  stroke(234, 192, 134);
  for (int i = 0; i < height; i += scl)
    line(0, i, width, i);
  for (int j = 0; j < width; j += scl)
    line(j, 0, j, height);

  best = score > best ? score : best;
  fill(0);
  textSize(16);
  textFont(createFont("Courier", 16));
  textAlign(LEFT);
  text("Score: " + score, 20, 30);
  textAlign(RIGHT);
  text("Best: " + best, width - 20, 30);

  doodler.show();

  for (int i = obstacles.size() - 1; i >= 0; i--) {
    Obstacle o = obstacles.get(i);
    o.show();
    if (o.lands(doodler)) {
      jump = true;
      if (!o.landed) {
        for (int j = obstacles.size() - 1; j >= 0; j--) {
          Obstacle o2 = obstacles.get(j);
          o2.moveDown();
        }
        score += 10;
        o.landed = true;
      }
    }
    if (o.offScreen()) {
      obstacles.remove(i);
      while (true) {
        float a = random(1);
        int n = a < 0.75 ? 1 : 2;
        for (int j = 0; j < n; j++) {
          obstacles.add(new Obstacle());
          if (obstacles.size() == totalObstacles)
            break;
        }
        posY -= random(50, 80);
      }
    }
  }

  if (!gameOver) {
    if (keyPressed) {
      if (key == 'a' || keyCode == LEFT)
        doodler.moveLeft();
      else if (key == 'd' || keyCode == RIGHT)
        doodler.moveRight();
      else if (key == ' ') {
        gameStart = true;
        jump = true;
      }
    }
  }

  if (jump) {
    doodler.y -= 10;
    count += 10;
    if (count > 300) {
      count = 0;
      jump = false;
    }
  }


  if (gameStart) {
    doodler.y += 5;
    gameOver = doodler.y > height;
  }

  if (gameOver) {
    falling();
    noStroke();
    fill(255, 100);
    rect(0, 0, width, height);
    fill(0);
    textSize(44);
    textFont(createFont("Courier", 44));
    textAlign(CENTER, CENTER);
    text("Game Over", width / 2, height / 2 - 50);
    textSize(20);
    text("Click to restart", width / 2, height / 2 - 50 + 40);
  }
}

void falling() {
  for (int j = 0; j < 100; j++) {
    for (int i = obstacles.size() - 1; i >= 0; i--) {
      Obstacle o = obstacles.get(i);
      o.moveUp();
    }
  }
}

void mousePressed() {
  newGame();
}