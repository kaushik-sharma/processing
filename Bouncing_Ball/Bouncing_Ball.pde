float x = 600;
float y = 300;
float r = 25;

float xSpeed = 30;
float ySpeed = 10;

void setup() {
  size(800, 600);
}

void draw() {
  if (width - x <= r | x <= 0) {
    xSpeed *= -1;
  }

  if (height - y <= r | y <= 0) {
    ySpeed *= -1;
  }

  x += xSpeed;
  y += ySpeed;

  noStroke();
  fill(random(255), random(255), random(255));
  ellipse(x, y, r * 2, r * 2);
}