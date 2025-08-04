int symmetry = 6;
float angle = 360 / symmetry;
float xoff = 0;

void setup() {
  size(800, 800);
  background(127);
  //colorMode(HSB);
}

void draw() {
  translate(width / 2, height / 2);

  if (mouseX > 0 & mouseX < width & mouseY > 0 & mouseY < height) {
    float mx = mouseX - width / 2;
    float my = mouseY - height / 2;
    float pmx = pmouseX - width / 2;
    float pmy = pmouseY - height / 2;

    if (mousePressed) {
      float hu = map(sin(xoff), -1, 1, 0, 255);
      xoff += 1;
      stroke(hu, 100);
      for (int i = 0; i < symmetry; i++) {
        rotate(angle);
        //let d = dist(mx, my, pmx, pmy);
        //let sw = map(d, 0, 16, 16, 2);
        strokeWeight(2);
        line(mx, my, pmx, pmy);
        push();
        scale(1, -1);
        line(mx, my, pmx, pmy);
        pop();
      }
    }
  }
}
