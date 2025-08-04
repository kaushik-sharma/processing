ArrayList<PVector> heart = new ArrayList<PVector>();
float a = 0;
boolean drawing = true;

void setup() {
  size(500, 500);
}

void draw() {
  background(255);
  translate(width / 2, height / 2);

  fill(150, 0, 100);
  noStroke();
  beginShape();
  for (PVector v : heart) {
    float r = map(a, 0, TWO_PI, 0, TWO_PI * 4);
    r = map(sin(r), -1, 1, height / 80, height / 40);
    vertex(r * v.x, r * v.y);
  }
  endShape();

  if (drawing) {
    float x = 16 * pow(sin(a), 3);
    float y = -(13 * cos(a) - 5 * cos(2 * a) - 2 * cos(3 * a) - cos(4 * a));
    heart.add(new PVector(x, y));
    a += 0.02;
  } else {
    heart.remove(0);
    a -= 0.02;
  }

  if (a >= TWO_PI) {
    drawing = false;
  } else if (heart.size() == 0) {
    drawing = true;
  }
}
