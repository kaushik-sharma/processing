ArrayList<Obstacle> blobs;
Ray ray;
ArrayList<PVector> glow;

void restart() {
  blobs = new ArrayList<Obstacle>();
  for (int i = 0; i < 10; i++) {
    float r = random(10, 50);
    float x = random(r, width - r);
    float y = random(r, height - r);
    blobs.add(new Obstacle(x, y, r));
  }
  ray = new Ray(width / 2, height / 2, 0);
  glow = new ArrayList<PVector>();
}

void settings() {
  size(800, 500);
  restart();
}

void draw() {
  background(0);
  for (Obstacle blob : blobs) {
    blob.update();
    blob.boundary();
    blob.show();
  }
  ray.march(blobs);
  ray.rotate(0.005);
  for (PVector glow : this.glow) {
    strokeWeight(1);
    stroke(255);
    point(glow.x, glow.y);
  }
}

float signedDistance(PVector a, PVector b, float r) {
  return PVector.dist(a, b) - r;
}

void keyPressed() {
  if (key == ' ') {
    restart();
  }
}