ArrayList<PVector> points, hull;
PVector leftMost, currentVertex, nextVertex, checking;
int index, nextIndex;
boolean done;

void newPoints() {
  points = new ArrayList<PVector>();
  hull = new ArrayList<PVector>();
  index = 2;
  nextIndex = -1;
  done = false;

  for (int i = 0; i < 200; i++) {
    points.add(new PVector(random(10, width - 10), random(10, height - 10)));
  }  

  for (int i = 1; i < points.size(); i++) {
    for (int j = points.size() - 1; j >= i; j--) {
      if (points.get(j - 1).x > points.get(j).x) {
        PVector temp = points.get(j - 1);
        points.set(j - 1, points.get(j));
        points.set(j, temp);
      }
    }
  }  

  leftMost = points.get(0);
  currentVertex = leftMost;
  hull.add(currentVertex);
  nextVertex = points.get(1);
}

void keyPressed() {
  if (key == ' ') {
    newPoints();
  }
}

void settings() {
  size(500, 500);
}

void setup() {
  newPoints();
}

void draw() {
  background(255);

  for (PVector point : points) {
    stroke(0);
    strokeWeight(4);
    point(point.x, point.y);
  }

  beginShape();
  stroke(0, 0, 255);
  strokeWeight(2);
  fill(0, 0, 255, 50);
  for (PVector point : hull) {
    vertex(point.x, point.y);
  }
  if (!done) {
    endShape();
  } else {
    endShape(CLOSE);
  }

  stroke(0, 255, 0);
  strokeWeight(8);
  point(leftMost.x, leftMost.y);

  stroke(200, 0, 255);
  strokeWeight(8);
  point(currentVertex.x, currentVertex.y);

  if (!done) {
    stroke(255, 255, 0);
    strokeWeight(2);
    line(currentVertex.x, currentVertex.y, nextVertex.x, nextVertex.y);
  }

  if (!done) {
    checking = points.get(index);
    stroke(50, 100, 200);
    strokeWeight(2);
    line(currentVertex.x, currentVertex.y, checking.x, checking.y);

    PVector a = PVector.sub(nextVertex, currentVertex);
    PVector b = PVector.sub(checking, currentVertex);
    PVector crossProduct = a.cross(b);
    if (crossProduct.z < 0) {
      nextVertex = checking;
      nextIndex = index;
    }

    index++;

    if (index == points.size()) {
      if (nextVertex == leftMost) {
        done = true;
      } else {
        hull.add(nextVertex);
        currentVertex = nextVertex;
        nextVertex = leftMost;
        index = 0;
      }
    }
  }
}
