class Obstacle extends Rectangle {

  float speed;
  int colObstacle;

  Obstacle(float x, float y, float w, float h, float s, color cO) {
    super(x, y, w, h);
    speed = s;
    colObstacle = cO;
  }

  void update() {
    x += speed;

    if (speed > 0 && x > width + grid) {
      x = -w - grid;
    } else if (speed < 0 && x < -w - grid) {
      x = width + grid;
    }
  }

  void show() {
    noStroke();
    fill(colObstacle);
    rect(x, y, w, h);
  }
}