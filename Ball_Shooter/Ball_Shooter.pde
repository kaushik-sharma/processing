Gun gun;
ArrayList<Bullet> bullets;
ArrayList<Obstacle> obstacles;
boolean gameover;
int score;

void setup() {
  size(1400, 800);
  newGame();
}

void draw() {
  background(255);

  if (!gameover) {
    if (frameCount % 30 == 0) {
      obstacles.add(new Obstacle(random(100, width - 100), -100));
    }
  }

  gun.show();

  for (int i = bullets.size() - 1; i >= 0; i--) {
    Bullet bullet = bullets.get(i);
    bullet.move();
    bullet.show();
    bullet.checkCollision();
    bullet.checkOffScreen();
  }

  for (int i = obstacles.size() - 1; i >= 0; i--) {
    Obstacle obstacle = obstacles.get(i);
    obstacle.move();
    obstacle.show();
    obstacle.checkCollisionWithGround();
  }

  textSize(32);
  text(score, width - 100, 50);
}

void newGame() {
  gun = new Gun(width / 2 - 10, height - 50);
  bullets = new ArrayList<Bullet>();
  obstacles = new ArrayList<Obstacle>();
  gameover = false;
  score = 0;
}

void mousePressed() {
  if (!gameover) {
    bullets.add(new Bullet(gun.getX() + gun.getW() / 2, gun.getY() + 5));
  }
}

void mouseMoved() {
  if (!gameover) {
    gun.setX(constrain(mouseX, 0, width - gun.getW()));
  }
}

void keyPressed() {
  if (key == ' ') {
    newGame();
  }
}
