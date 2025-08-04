float f(float x) {
  // y = mx + b;
  return 0.2 * x + 0.3;
}

class Point {

  float x;
  float y;
  float bias = 1;
  int label;

  Point(float x_, float y_) {
    x = x_;
    y = y_;
  }

  Point() {
    x = random(-1, 1);
    y = random(-1, 1);

    float lineY = f(x);
    if (y > lineY) {
      label = 1;
    } else {
      label = -1;
    }
  }

  float pixelX() {
    return map(x, -1, 1, 0 + d / 2, width - d / 2);
  }

  float pixelY() {
    return map(y, -1, 1, height - d / 2, 0 + d / 2);
  }

  void show() {
    if (label == 1) {
      fill(255);
    } else {
      fill(0);
    }
    stroke(0);
    float px = pixelX();
    float py = pixelY();
    ellipse(px, py, d, d);
  }
}