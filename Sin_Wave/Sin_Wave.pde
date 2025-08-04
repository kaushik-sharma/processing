float value;
float x;
float y;

void setup() {
  fullScreen();
  background(255);
}

void draw() {
  for (int i = 0; i < 10; i++) {
    stroke(0);
    strokeWeight(1);
    line(0, height / 2, width, height / 2);
    strokeWeight(4);
    point(x, y);
    x += 0.5;
    value += 0.01;
    y = map(sin(value), -1, 1, height / 2 - 100, height / 2 + 100);
    if (x > width) {
      x = 0;
      background(255);
    }
  }
}
