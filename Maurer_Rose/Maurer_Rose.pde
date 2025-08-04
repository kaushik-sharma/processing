float n = 0;
float d = 0;

void setup() {
  size(800, 800);
}

void draw() {
  background(0);
  translate(width / 2, height / 2);

  strokeWeight(1);
  stroke(255);
  noFill();
  beginShape();
  for (int i = 0; i <= 360; i++) {
    float k = i * d;
    float r = 250 * sin(radians(n * k));
    float x = r * cos(radians(k));
    float y = r * sin(radians(k));
    vertex(x, y);
  }
  endShape();

  strokeWeight(4);
  stroke(255, 0, 255);
  beginShape();
  for (int i = 0; i <= 360; i++) {
    float k = i;
    float r = 250 * sin(radians(n * k));
    float x = r * cos(radians(k));
    float y = r * sin(radians(k));
    vertex(x, y);
  }
  endShape();

  n += 0.001;
  d += 0.003;
}
