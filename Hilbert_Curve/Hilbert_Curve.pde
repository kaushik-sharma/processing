int order = 4;
int n;
int total;
PVector[] path;
int counter;

PVector hilbert(int i) {
  PVector[] points = new PVector[] {
    new PVector(0, 0), 
    new PVector(0, 1), 
    new PVector(1, 1), 
    new PVector(1, 0)
  };

  int index = i & 3;
  PVector v = points[index];

  for (int j = 1; j < order; j++) {
    i = i >>> 2;
    index = i & 3;
    float len = pow(2, j);

    switch(index) {
    case 0:
      float temp = v.x;
      v.x = v.y;
      v.y = temp;
      break;
    case 1:
      v.y += len;
      break;
    case 2:
      v.x += len;
      v.y += len;
      break;
    case 3:
      float temp2 = len - 1 - v.x;
      v.x = 2 * len - 1 - v.y;
      v.y = temp2;
      break;
    }
  }

  return v;
}

void keyPressed() {
  if (keyCode == UP) {
    order = constrain(++order, 1, 8);
    reset();
  } else if (keyCode == DOWN) {
    order = constrain(--order, 1, 8);
    reset();
  }
}

void reset() {
  n = (int) pow(2, order);
  total = (int) pow(n, 2);
  path = new PVector[total];
  counter = 0;

  for (int i = 0; i < total; i++) {
    path[i] = hilbert(i);
    float len = width / n;
    path[i].mult(len);
    path[i].add(len / 2, len / 2);
  }
}

void setup() {
  colorMode(HSB, 360, 255, 255);
  reset();
  size(1024, 1024, P2D);
}

void draw() {
  background(0);

  for (int i = 1; i < counter; i++) {
    float hue = map(i, 1, path.length, 0, 360);
    stroke(hue, 255, 255);
    line(path[i].x, path[i].y, path[i - 1].x, path[i - 1].y);
  }

  counter += 50;
  counter = constrain(counter, 0, path.length);

  textSize(32);
  text("Order: " + order, 50, 50);
}
