ArrayList<Box> sponge;
float a = 0;

void setup() {
  size(500, 500, P3D);
  sponge = new ArrayList<Box>();
  Box b = new Box(0, 0, 0, 200);
  sponge.add(b);
}

void draw () {
  background(51);
  stroke(255);
  noFill();
  lights();

  translate(width / 2, height / 2);
  rotateX(a * 1);
  rotateY(a * 1);
  rotateZ(a * 1);
  for (Box b : sponge) {
    b.show();
  }
  a += 0.01;
}

void mousePressed() {
  ArrayList<Box> next = new ArrayList<Box>();
  for (Box b : sponge) {
    ArrayList<Box> newBoxes = b.generate();
    next.addAll(newBoxes);
  }
  sponge = next;
}