int rows;
int cols;
int scl = 20;
int w = 2000;
int h = 1600;
float flying = 0;
float terrain[][];
float mapXOff = 50;
float mapYOff = 50;

void setup() {
  size(600, 600, P3D);

  rows = h / scl;
  cols = w / scl;
  terrain = new float[rows][cols];
}

void draw() {
  if (keyPressed) {
    if (keyCode == LEFT) {
      mapXOff -= 5;
    } else if (keyCode == RIGHT) {
      mapXOff += 5;
    } else if (keyCode == UP) {
      mapYOff -= 5;
    } else if (keyCode == DOWN) {
      mapYOff += 5;
    } else if (key == ' ') {
      mapXOff = 50;
      mapYOff = 50;
    }
  }

  flying -= 0.1;
  float yOff = flying;
  for (int i = 0; i < rows; i++) {
    float xOff = 0;
    for (int j = 0; j < cols; j++) {
      terrain[i][j] = map(noise(xOff, yOff), 0, 1, -mapXOff, mapYOff);
      xOff += 0.2;
    }
    yOff += 0.2;
  }

  background(0, 191, 255);
  noStroke();
  fill(255, 255, 0);
  ellipse(500, 60, 100, 100);

  stroke(255);
  fill(50, 250, 100);
  translate(width / 2, height / 2 + 50);
  rotateX(PI / 3);  
  translate(-w / 2, -h / 2);
  for (int i = 0; i < rows - 1; i++) {
    beginShape(TRIANGLE_STRIP);
    for (int j = 0; j < cols; j++) {
      vertex(j * scl, i * scl, terrain[i][j]);
      vertex(j * scl, (i + 1) * scl, terrain[i + 1][j]);
    }
    endShape();
  }
}
