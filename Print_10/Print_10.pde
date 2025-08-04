int x;
int y;
int spacing = 20;

void setup() {
  //size(500, 500);
  fullScreen();
  background(255);
}

void draw() {
  stroke(0);
  //stroke(random(256), random(256), random(256));
  if (random(1) < 0.5) {
    line(x, y, x + spacing, y + spacing);
  } else {
    line(x, y + spacing, x + spacing, y);
  }
  x += spacing;
  if (x >= width) {
    x = 0;
    y += spacing;
  }
  if (y >= height) {
    noLoop();
  }
}
