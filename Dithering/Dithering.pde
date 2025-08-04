PImage kitten;
float errR;
float errG;
float errB;

int index(int x, int y) {
  return x + y * kitten.width;
}

void function(int index, float value) {
  color c = kitten.pixels[index];
  float r = red(c) + errR * value / 16;
  float g = green(c) + errG * value / 16;
  float b = blue(c) + errB * value / 16;
  kitten.pixels[index] = color(r, g, b);
}

void setup() {
  size(1000, 500);
  kitten = loadImage("kitten.jpg");
  //kitten.filter(GRAY);
  image(kitten, 0, 0);
}

void draw() {
  kitten.loadPixels();
  for (int y = 0; y < kitten.height - 1; y++) {
    for (int x = 1; x < kitten.width - 1; x++) {
      color pix = kitten.pixels[index(x, y)];
      float oldR = red(pix);
      float oldG = green(pix);
      float oldB = blue(pix);
      int factor = 2;
      int newR = round((factor * oldR / 255) * (255 / factor));
      int newG = round((factor * oldG / 255) * (255 / factor));
      int newB = round((factor * oldB / 255) * (255 / factor));
      kitten.pixels[index(x, y)] = color(newR, newG, newB);

      errR = oldR - newR;
      errG = oldG - newG;
      errB = oldB - newB;

      function(index(x + 1, y), 7.0);
      function(index(x - 1, y + 1), 3.0);
      function(index(x, y + 1), 5.0);
      function(index(x + 1, y + 1), 1.0);
    }
  }
  kitten.updatePixels();
  image(kitten, kitten.width, 0);
}
