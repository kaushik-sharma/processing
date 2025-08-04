class Paddle {

  float posX = width / 2 - 50;
  float posY = height - 40;
  float w = 150;
  float h = 20;
  boolean movingLeft;
  boolean movingRight;

  void show() {
    fill(0);
    noStroke();
    rect(posX, posY, w, h);
  }

  void move(int step) {
    posX += step;
  }

  void update() {
    if (movingLeft) {
      move(-10);
    } else if (movingRight) {
      move(10);
    }
  }

  void checkEdges() {
    if (posX <= 0) { 
      posX = 0;
    } else if (posX >= width - w) {
      posX = width - w;
    }
  }
}
