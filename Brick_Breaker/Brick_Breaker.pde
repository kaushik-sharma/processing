Paddle paddle;
Ball ball;
ArrayList<Brick> bricks;

boolean gameStart;
boolean gameWon;
boolean gameLost;

float totalBricks = 50;

void newGame() {
  gameStart = false;
  gameWon = false;
  gameLost = false;

  paddle = new Paddle();
  ball = new Ball();
  bricks = new ArrayList<Brick>();

  for (int i = 0; i < totalBricks; i++) {
    bricks.add(new Brick());
  }

  for (int i = bricks.size() - 1; i >= 0; i--) {
    Brick b = bricks.get(i);
    for (int j = bricks.size() - 1; j >= 0; j--) {
      Brick other = bricks.get(j);
      if (b != other && b.intersects(other)) {
        bricks.remove(j);
        i--;
      }
    }
  }
}

void setup() {
  fullScreen();
  newGame();
}

void draw() {
  background(255);

  if (gameWon) {
    ball.velX = 0;
    ball.velY = 0;
    println("YOU WIN");
    newGame();
  }

  if (gameLost) {
    ball.velX = 0;
    ball.velY = 0;
    println("YOU LOST");
    newGame();
  }

  paddle.show();
  if (gameStart) 
    paddle.update();
  if (gameStart) 
    paddle.checkEdges();

  ball.show();
  if (gameStart) 
    ball.update();
  if (gameStart) 
    ball.checkEdges();

  if (ball.hitsPaddle(paddle)) {
    ball.dirY *= -1;
  }

  for (int i = bricks.size() - 1; i >= 0; i--) { 
    Brick b = bricks.get(i);
    b.show();
    if (ball.hitsBrick(b)) {
      if (b.r >= 20) { 
        b.r /= 2;
      } else {
        bricks.remove(i);
      }
      ball.dirY *= -1;
    }
  }

  if (bricks.size() == 0)
    gameWon = true;
}

void keyPressed() {
  if (key == 'a' || key == 'A')
    paddle.movingLeft = true;
  else if (key == 'd' || key == 'D')
    paddle.movingRight = true;
  else if (key == ' ')
    gameStart = true;
  else if (key == 'n' || key == 'N')
    newGame();
}

void keyReleased() {
  paddle.movingLeft = false;
  paddle.movingRight = false;
}
