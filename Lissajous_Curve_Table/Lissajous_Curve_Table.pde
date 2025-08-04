int scale;
int rows;
int cols;
float angle;
Curve[][] curves;

void drawEllipse(float x, float y, float d) {
  stroke(255);
  strokeWeight(1);
  noFill();
  ellipse(x, y, d, d);
}

void drawPoint(float x, float y) {
  stroke(255);
  strokeWeight(8);
  point(x, y);
}

void drawLine(float x1, float y1, float x2, float y2) {
  stroke(255, 50);
  strokeWeight(1);
  line(x1, y1, x2, y2);
}

void setup() {
  fullScreen(P2D);
  scale = 80;
  rows = height / scale - 1;
  cols = width / scale - 1;
  angle = -HALF_PI;
  curves = new Curve[rows][cols];
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      curves[i][j] = new Curve();
    }
  }
}

void draw() {
  background(0);

  float radius = 0.8 * scale / 2;

  for (int i = 0; i < rows; i++) {
    float cx = scale / 2;
    float cy = scale + i * scale + scale / 2;
    float x = radius * cos(angle * (i + 1));
    float y = radius * sin(angle * (i + 1));
    drawEllipse(cx, cy, radius * 2);
    drawPoint(cx + x, cy + y);
    drawLine(0, cy + y, width, cy + y);
    for (int j = 0; j < cols; j++) {
      curves[i][j].setY(cy + y);
    }
  }

  for (int j = 0; j < cols; j++) {
    float cx = scale + j * scale + scale / 2;
    float cy = scale / 2;
    float x = radius * cos(angle * (j + 1));
    float y = radius * sin(angle * (j + 1));
    drawEllipse(cx, cy, radius * 2);
    drawPoint(cx + x, cy + y);
    drawLine(cx + x, 0, cx + x, height);
    for (int i = 0; i < rows; i++) {
      curves[i][j].setX(cx + x);
    }
  }

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      curves[i][j].addPoint();
      curves[i][j].show();
    }
  }

  angle -= 0.01;

  if (angle < -TWO_PI - HALF_PI) {
    saveFrame("Lissajous.png");
    angle = -HALF_PI;
    for (int i = 0; i < rows; i++) {
      for (int j = 0; j < cols; j++) {
        curves[i][j] = new Curve();
      }
    }
  }
}
