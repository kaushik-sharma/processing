float radius;
int total;
float factor;
float dir;
float amt;

PVector getVector(float index) {
  float angle = map(index % total, 0, total, 0, TWO_PI);
  PVector v = PVector.fromAngle(angle + PI);
  v.mult(radius);
  return v;
}

void setup() {
  fullScreen(P2D);
  radius = height / 2 - 16;
  factor = 0;
  dir = 1;
  amt = 0;
}

void draw() {
  background(255);

  total = round(map(mouseY, 0, height, 0, 400));
  amt = dir == 1 ? amt + 0.0001 : dir == -1 ? amt - 0.0001 : amt;
  dir = amt <= 0 || amt >= 1 ? dir * -1 : dir;
  factor = lerp(0, 200, amt);

  fill(0);
  textSize(20);
  text("Total: " + total, 50, 50);
  text("Factor: " + factor, 50, 70);

  translate(width / 2, height / 2);

  //stroke(random(256), random(256), random(256));
  stroke(0);
  noFill();
  circle(0, 0, radius * 2);

  for (int i = 0; i < total; i++) {
    PVector a = getVector(i);
    PVector b = getVector(i * factor);
    //stroke(random(256), random(256), random(256));
    stroke(0);
    line(a.x, a.y, b.x, b.y);
  }
}
