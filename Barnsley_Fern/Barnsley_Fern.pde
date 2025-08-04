float x;
float y;

void setup() {
  size(600, 800);
  background(255);
}

void draw() {
  for (int i = 0; i < 1000; i++) {
    float px = map(x, -2.1820, 2.6558, 0, width);
    float py = map(y, 0, 9.9983, height, 0);
    float r = map(x, -2.1820, 2.6558, 0, 255);
    float g = map(y, 0, 9.9983, 0, 255);
    float b = frameCount % 60;
    stroke(r, g, b);
    point(px, py);

    float nextX;
    float nextY;
    float rnd = random(1);

    if (rnd <= 0.01) {
      nextX = 0;
      nextY = 0.16 * y;
    } else if (rnd > 0.01 && rnd <= 0.85) {
      nextX = 0.85 * x + 0.04 * y;
      nextY = -0.04 * x + 0.85 * y + 1.6;
    } else if (rnd > 0.85 && rnd <= 0.92) {
      nextX = 0.2 * x - 0.26 * y;
      nextY = 0.23 * x + 0.22 * y + 1.6;
    } else {
      nextX = -0.15 * x + 0.28 * y;
      nextY = 0.26 * x + 0.24 * y + 0.44;
    }

    x = nextX;
    y = nextY;
  }
}
