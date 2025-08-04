Tentacle t;

void setup() {
  size(800, 600);

  t = new Tentacle(width / 2, height);
}

void draw() {
  background(50);

  t.update();
  t.show();
}