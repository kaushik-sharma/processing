void setup() {
  size(800, 600);
}

void draw() {
  background(0);
  int posX = mouseX;
  int posY = mouseY;
  int w = 200;
  int h = 100;
  rect(posX, posY, w, h);
}