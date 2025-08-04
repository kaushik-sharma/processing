float n1 = 0.3;
float n2 = 0.3;
float n3 = 0.3;
float m;
float a = 1;
float b = 1;
float osc;

float supershapes(float angle) {  
  float part1 = (1 / a) * cos((m / 4) * angle);
  part1 = abs(part1);
  part1 = pow(part1, n2);

  float part2 = (1 / b) * sin((m / 4) * angle);
  part2 = abs(part2);
  part2 = pow(part2, n3);

  float radius = part1 + part2;
  radius = pow(radius, 1 / n1);
  radius = 1 / radius;

  return radius;
}

void setup() {
  size(400, 400);
}

void draw() {
  background(51);

  m = map(sin(osc), -1, 1, 0, 10);
  osc += 0.01;

  translate(width / 2, height / 2);

  float mult = 100;
  float total = 500;
  float increment = TWO_PI / total;

  beginShape();
  for (float angle = 0; angle < TWO_PI; angle += increment) {
    float radius = supershapes(angle);
    float x = mult * radius * cos(angle);
    float y = mult * radius * sin(angle);
    stroke(255);
    noFill();
    vertex(x, y);
  }
  endShape(CLOSE);
}
