ArrayList<PVector> allPoints = new ArrayList<PVector>();
float epsilon = 0;

void setup() {
  //size(600, 400);
  fullScreen();
  for (int x = 0; x < width; x++) {
    float xVal = map(x, 0, width, 0, 5);
    float yVal = exp(-xVal) * cos(TWO_PI * xVal);
    float y = map(yVal, -1, 1, height, 0);
    allPoints.add(new PVector(x, y));
  }
}

void draw() {
  ArrayList<PVector> rdpPoints = new ArrayList<PVector>();
  int total = allPoints.size();
  PVector start = allPoints.get(0);
  PVector end = allPoints.get(total - 1);
  rdpPoints.add(start);
  rdp(0, total - 1, allPoints, rdpPoints);
  rdpPoints.add(end);

  epsilon += 0.1;
  epsilon = epsilon > 100 ? 0 : epsilon;

  background(0);

  strokeWeight(4);
  stroke(255);
  noFill();
  beginShape();
  for (PVector v : allPoints) {
    vertex(v.x, v.y);
  }
  endShape();

  strokeWeight(2);
  stroke(255, 0, 255);
  noFill();
  beginShape();
  for (PVector v : rdpPoints) {
    vertex(v.x, v.y);
  }
  endShape();

  stroke(255);
  textSize(40);
  textAlign(LEFT, TOP);
  text("Epsilon: " + epsilon, 50, 0);
  text("n: " + rdpPoints.size(), 50, 50);
}

void rdp(int startIndex, int endIndex, ArrayList<PVector> allPoints, ArrayList<PVector> rdpPoints) {
  int nextIndex = findFurthest(allPoints, startIndex, endIndex);
  if (nextIndex > 0) {
    if (startIndex != nextIndex) {
      rdp(startIndex, nextIndex, allPoints, rdpPoints);
    }
    rdpPoints.add(allPoints.get(nextIndex));
    if (endIndex != nextIndex) {
      rdp(nextIndex, endIndex, allPoints, rdpPoints);
    }
  }
}

int findFurthest(ArrayList<PVector> points, int a, int b) {
  float recordDistance = -1;
  PVector start = points.get(a);
  PVector end = points.get(b);
  int furthestIndex = -1;
  for (int i = a + 1; i < b; i++) {
    PVector currentPoint = points.get(i);
    float d = lineDistance(currentPoint, start, end);
    if (d > recordDistance) {
      recordDistance = d;
      furthestIndex = i;
    }
  }
  return recordDistance > epsilon ? furthestIndex : -1;
}

float lineDistance(PVector c, PVector a, PVector b) {
  PVector norm = scalarProjection(c, a, b);
  return PVector.dist(c, norm);
}

PVector scalarProjection(PVector p, PVector a, PVector b) {
  PVector ap = PVector.sub(p, a);
  PVector ab = PVector.sub(b, a);
  ab.normalize();
  ab.mult(ap.dot(ab));
  return PVector.add(a, ab);
}