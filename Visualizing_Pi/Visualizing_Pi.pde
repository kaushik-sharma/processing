String pi;
int[] digits;
int index = 0;

void setup() {
  size(450, 450);
  pi = loadStrings("PI_1_Million.txt")[0];
  String[] sdigits = pi.split("");
  digits = int(sdigits);
  background(0);
  translate(width / 2, height / 2);
  stroke(255);
  noFill();
  ellipse(0, 0, 400, 400);
}

void draw() {
  translate(width / 2, height / 2);
  int digit = digits[index];
  int nextDigit = digits[index + 1];
  index++;

  float diff = TWO_PI / 9;
  float a1 = map(digit, 0, 9, 0, TWO_PI) + random(-diff, diff);
  float a2 = map(nextDigit, 0, 9, 0, TWO_PI) + random(-diff, diff);

  float x1 = 200 * cos(a1);
  float y1 = 200 * sin(a1);

  float x2 = 200 * cos(a2);
  float y2 = 200 * sin(a2);

  stroke(255, 50);
  line(x1, y1, x2, y2);
}