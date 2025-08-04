float angle;
int w;
float maxAngle;
float maxDist;

void setup() {
  size(600, 600, P3D);
  angle = 0;
  w = 30;
  maxAngle = atan(cos(QUARTER_PI));
  maxDist = dist(0, 0, 200, 200);
  ortho(-500, 500, 500, -500, 0, 1000);
}

void draw() {
  background(255);

  translate(0.5 * width, 0.5 * height);
  rotate(PI);
  rotateX(-maxAngle);
  rotateY(-QUARTER_PI);

  for (int z = 0; z < height; z += w) {
    for (int x = 0; x < width; x += w) {
      float dist = dist(x, z, 0.5 * width, 0.5 * height);
      float offset = map(dist, 0, maxDist, -PI, PI);
      float h = map(sin(angle + offset), -1, 1, 100, 400);
      pushMatrix();
      translate(x - 0.5 * width, 0, z - 0.5 * height);
      fill(frameCount % frameRate, frameRate % frameCount, frameCount % frameRate);
      box(w, h, w);
      popMatrix();
    }
  }

  angle -= 0.05;
}
