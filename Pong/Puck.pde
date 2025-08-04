class Puck {

  float x = width / 2;
  float y = height / 2;
  float xSpeed;
  float ySpeed;
  float r = 12;

  Puck() {
    reset();
  }

  void checkPaddleLeft(Paddle p) {
    if ((y < p.y + p.h / 2) && (y > p.y - p.h / 2) && (x - r < p.x + p.w / 2)) {
      if (x > p.x) {
        float diff = y - (p.y - p.h / 2);
        float rad = radians(45);
        float angle = map(diff, 0, p.h, -rad, rad);
        xSpeed = 5 * cos(angle);
        ySpeed = 5 * sin(angle);
        x = p.x + p.w / 2 + r;
      }
    }
  }

  void checkPaddleRight(Paddle p) {
    if ((y < p.y + p.h / 2) && (y > p.y - p.h / 2) && (x + r > p.x - p.w / 2)) {
      if (x < p.x) {
        float diff = y - (p.y - p.h / 2);
        float rad = radians(135);
        float angle = map(diff, 0, p.h, -rad, rad);
        xSpeed = 5 * cos(angle);
        ySpeed = 5 * sin(angle);
        x = p.x - p.w / 2 - r;
      }
    }
  }

  void show() {
    fill(255);
    noStroke();
    ellipse(x, y, r * 2, r * 2);
  }

  void update() {
    x += xSpeed;
    y += ySpeed;
  }

  void reset() {
    x = width / 2;
    y = height / 2;

    float angle = random(-PI / 4, PI / 4);
    xSpeed = 5 * cos(angle);
    ySpeed = 5 * sin(angle);

    if (random(1) < 0.5) {
      xSpeed *= -1;
    }
  }

  void edges() {
    if (y - r < 0 || y + r > height) {
      ySpeed *= -1;
    } else if (x - r < 0) {
      reset();
      rightScore++;
    } else if (x + r > width) {
      reset();
      leftScore++;
    }
  }
}