class Paddle {

  float x;
  float y = height / 2;
  float w = 20;
  float h = 100;
  float yChange = 0;

  Paddle(boolean left) {
    if (left) {
      x = w;
    } else {
      x = width - w;
    }
  }

  void update() {
    y += yChange;
    y = constrain(y, h / 2, height - h / 2);
  }

  void move(float steps) {
    yChange = steps;
  }

  void show() {
    fill(255);
    noStroke();
    rectMode(CENTER);
    rect(x, y, w, h);
  }
}