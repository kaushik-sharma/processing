class Doodler {

  float w = 30;
  float h = 80;
  float x = width / 2;
  float y = height - h;
  float speed = 8;
  float r = 10;
  color c = color(250, 200, 100);

  void show() {
    noStroke();
    fill(c);
    rect(x, y, w, h, r);
  }

  void moveLeft() {
    x = x < -w ? width : x - speed;
  }

  void moveRight() {
    x = x > width ? -w : x + speed;
  }
}