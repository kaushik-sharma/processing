ArrayList<PVector> cirPath = new ArrayList<PVector>();
ArrayList<PVector> triPath = new ArrayList<PVector>();
int spacing = 10;
int theta = 0;

PVector polarToCartesian(int radius, int angle) {
  return new PVector(radius * cos(radians(angle)), radius * sin(radians(angle)));
}

void setup() {
  size(400, 400);

  int radius = 100;
  int startA = 0;
  int endA = 120;
  PVector start = polarToCartesian(radius, startA);
  PVector end = polarToCartesian(radius, endA);
  for (int angle = startA; angle < 360; angle += spacing) {
    PVector cv = polarToCartesian(radius, angle);
    cirPath.add(cv);
    float amt = (angle % 120) / (endA - startA);
    PVector tv = PVector.lerp(start, end, amt);
    triPath.add(tv);

    if ((angle + spacing) % 120 == 0) {
      startA += 120;
      endA += 120;
      start = polarToCartesian(radius, startA);
      end = polarToCartesian(radius, endA);
    }
  }
}

void draw() {
  background(220);

  translate(width / 2, height / 2);
  rotate(radians(30));
  stroke(0);
  strokeWeight(4);
  noFill();
  float amt = (sin(radians(theta)) + 1) / 2;
  theta += 5;

  beginShape();
  for (int i = 0; i < cirPath.size(); i++) {
    PVector cv = cirPath.get(i);
    PVector tv = triPath.get(i);
    float x = lerp(cv.x, tv.x, amt);
    float y = lerp(cv.y, tv.y, amt);
    vertex(x, y);
  }
  endShape(CLOSE);
}
