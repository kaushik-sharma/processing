int i = 1;

void setup() {
  size(1200, 600);
  background(0);
}

void draw() {
  IntList sequence = new IntList();
  int n = i;
  do {
    sequence.append(n);
    n = collatz(n);
  } while (n != 1);
  sequence.append(1);
  sequence.reverse();

  float len = 5;
  float angle = 0.15;
  translate(0.5 * width, height);
  for (int j = 0; j < sequence.size(); j++) {
    int value = sequence.get(j);
    rotate(value % 2 == 0 ? angle : -angle);
    strokeWeight(2);
    stroke(frameCount % 255, 100, 255 % frameCount, 10);
    line(0, 0, 0, -len);
    translate(0, -len);
  }

  i++;
  if (i >= 10000) {
    noLoop();
  }
}

int collatz(int n) {
  return n % 2 == 0 ? n / 2 : (3 * n + 1) / 2;
}
