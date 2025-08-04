PImage img;
PImage sorted;

int i = 1;

void setup() {
  size(400, 200);

  //img = loadImage("Joker.jpg");
  img = loadImage("Data/Colorful1.jpg");
  //img = loadImage("Colorful2.jpg");
  //img = loadImage("Smoke.jpg");

  sorted = createImage(img.width, img.height, RGB);
  sorted = img.get();
  sorted.loadPixels();
}

void draw() {
  for (int n = 0; n < 50; n++) {
    if (i < sorted.pixels.length) {
      for (int j = sorted.pixels.length - 1; j >= i; j--) {
        if (hue(sorted.pixels[j - 1]) > hue(sorted.pixels[j])) {
          color temp = sorted.pixels[j - 1];
          sorted.pixels[j - 1] = sorted.pixels[j];
          sorted.pixels[j] = temp;
        }
      }

      sorted.updatePixels();

      image(img, 0, 0);
      image(sorted, img.width, 0);

      i++;
    }
  }
}
