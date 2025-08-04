import peasy.*;

PeasyCam cam;
Tree tree;

float minDist = 5;
float maxDist = 200;

void setup() {
  size(500, 600, P3D);
  cam = new PeasyCam(this, 600);
  tree = new Tree();
}

void draw() {
  background(51);
  tree.show();
  tree.grow();
}
