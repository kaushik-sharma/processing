int k = -4;

class Orbit {
  float x;
  float y;
  float r;
  int n;
  Orbit parent;
  Orbit child;
  float speed;
  float angle;

  Orbit(float x_, float y_, float r_, int n_) {
    this(x_, y_, r_, n_, null);
  }

  Orbit(float x_, float y_, float r_, int n_, Orbit p) {
    x = x_;
    y = y_;
    r = r_;
    n = n_;
    speed = (radians(pow(k, n - 1))) / resolution;
    parent = p;
    child = null;
    angle = -PI / 2;
  }

  Orbit addChild() {
    float newR = r / 3.0;
    float newX = x + r + newR;
    float newY = y;
    child = new Orbit(newX, newY, newR, n + 1, this);
    return child;
  }

  void update() {
    if (parent != null) {
      angle += speed;
      float rSum = r + parent.r;
      x = parent.x + rSum * cos(angle);
      y = parent.y + rSum * sin(angle);
    }
  }
}