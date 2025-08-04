double r = 200;

int totalDots = 0;
int circleDots = 0;

void setup() {
  size(900, 600);
  background(0);
}

void draw() {
  translate(width / 2, height / 2);

  for (int i = 0; i < 1000; i++) {
    double x = random((float) -r, (float) r);
    double y = random((float) -r, (float) r);
    double d = x * x + y * y;
    if (d < r * r) {
      circleDots++;
      totalDots++;
      stroke(100, 255, 0);
      point((float) x, (float) y);
    } else if (d > r * r) {
      totalDots++;
      stroke(0, 100, 255);
      point((float) x, (float) y);
    }
  }

  double tau = 8 * (double) circleDots / (double) totalDots;
  println(tau);
}
