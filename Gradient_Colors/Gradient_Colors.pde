enum Axis {
  xAxis, yAxis
}

color c1;
color c2;

void setup() {
  fullScreen();
  c1 = color(50, 200, 100);
  c2 = color(50, 100, 200);
  setGradient(Axis.yAxis);
}

void draw() {
}

void setGradient(Axis axis) {
  switch (axis) {
  case xAxis:
    for (int i = 0; i <= width; i++) {
      float inter = map(i, 0, width, 0, 1);
      color c = lerpColor(c1, c2, inter);
      stroke(c);
      line(i, 0, i, height);
    }
    break;
  case yAxis:
    for (int i = 0; i <= height; i++) {
      float inter = map(i, 0, height, 0, 1);
      color c = lerpColor(c1, c2, inter);
      stroke(c);
      line(0, i, width, i);
    }
    break;
  }
}
