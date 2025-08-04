int w;
int h;
int scl;
ArrayList<Ball> balls;
ArrayList<Obstacle> obstacles;
int totalObstacles;
int score;
int best;
boolean gameWon;
color[] c;

void newGame() {
  totalObstacles = 80;
  c = new color[5];
  c[0] = color(255, 0, 0);
  c[1] = color(0, 255, 0);
  c[2] = color(0, 0, 255);
  c[3] = color(255, 105, 180);
  c[4] = color(255, 255, 0);
  balls = new ArrayList<Ball>();
  int a = floor(random(5));
  balls.add(new Ball(c[a]));
  obstacles = new ArrayList<Obstacle>();
  int posX = 25;
  int posY = 25;
  for (int i = 0; i < totalObstacles; i++) {
    a = floor(random(5));
    obstacles.add(new Obstacle(posX, posY, c[a]));
    posY = posX >= w - 25 ? posY + 42 : posY;
    posX = posX >= w - 25 ? 25 : posX + 42;
  }
  score = 0;
  gameWon = false;
}

void keyPressed() {
  if (key == ' ')
    newGame();
}

void mousePressed() {
  for (int i = balls.size() - 1; i >= 0; i--) {
    Ball b = balls.get(i);
    b.shoot = true;
  }
  int a = floor(random(5));
  balls.add(new Ball(c[a]));
}

void setup() {
  size(1000, 600);
  w = 800;
  h = 600;
  scl = 50;
  newGame();
}

void draw() {
  background(51);
  noFill();
  stroke(255);
  strokeWeight(4);
  rect(2, 2, w, h - 100, 20);

  for (int i = 0; i < obstacles.size(); i++) {
    Obstacle o = obstacles.get(i);
    o.show();
  }

  for (int i = balls.size() - 1; i >= 0; i--) {
    Ball b = balls.get(i);
    b.show();
    b.move();
    b.shoot();
    for (int j = obstacles.size() - 1; j >= 0; j--) {
      Obstacle o = obstacles.get(j);
      if (b.hits(o)) {
        if (b.matchColor(o)) {
          obstacles.remove(j);
          balls.remove(i);
          score += 10;
          break;
        } else {
          obstacles.add(new Obstacle(b.x, b.y, b.c));
          balls.remove(i);
          break;
        }
      }
    }
  }

  best = score > best ? score : best;
  fill(255);
  textSize(24);
  textFont(createFont("Courier", 24));
  textAlign(LEFT);
  text("Score: " + score, w + 5, 20);
  text("Best: " + best, w + 5, 60);

  if (obstacles.size() <= 0)
    gameWon = true;

  if (gameWon) {
    fill(255, 100);
    noStroke();
    rect(0, 0, width, height);
    fill(255);
    textSize(24);
    textFont(createFont("Courier", 24));
    textAlign(CENTER);
    text("Press space for new game.", width / 2, height / 2);
  }
}
