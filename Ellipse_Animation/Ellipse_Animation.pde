float x;

void setup() {
  size(800, 600);
  x = 400;
}

void draw() {
  x = x > width ? 0 : x + 300;
  noStroke();
  fill(random(0, 255), random(0, 255), 255);
  ellipse(x, 300, 100, 100);
  ellipse(x, 400, 100, 100);
  ellipse(x, 500, 100, 100);
}