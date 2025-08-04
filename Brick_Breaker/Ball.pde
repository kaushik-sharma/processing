class Ball {

  float posX = width / 2;
  float posY = height / 2;
  float r = 25;
  float dirX = 1;
  float dirY = 1;
  float velX = 4;
  float velY = 4;

  void show() {
    fill(0);
    noStroke();
    ellipse(posX, posY, r * 2, r * 2);
  }

  void update() {
    posX += velX * dirX;
    posY += velY * dirY;
  }

  void checkEdges() {
    if (posX <= r) {
      dirX *= -1;
    } else if (posX >= width - r) {
      dirX *= -1;
    } else if (posY <= r) {
      dirY *= -1;
    } else if (posY >= height - r) {
      gameLost = true;
    }
  }

  boolean hitsPaddle(Paddle paddle) {
    return posY <= paddle.posY &&
      posY >= paddle.posY - r &&
      posX >= paddle.posX - r &&
      posX <= paddle.posX + paddle.w + r;
  }

  boolean hitsBrick(Brick brick) {
    float distance = dist(posX, posY, brick.posX, brick.posY);
    return distance <= r + brick.r;
  }
}
