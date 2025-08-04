int bits = 1;
int shades = (int) pow(2, bits);

void setup() {
  fullScreen();
}

void draw() {
  background(0);

  float w = displayWidth / shades;
  int factor = 256 / shades;
  color[] colors = new color[shades];
  for (int i = 0; i < shades; i++) {
    colors[i] = (int) (factor * i);
    println((int) (factor * i));
  }

  for (int i = 0; i < shades; i++) {
    float x = i * w;
    noStroke();
    fill(colors[i]);
    rect(x, 0, w, displayHeight);
  }

  //exit();
}
