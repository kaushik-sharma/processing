PImage img;
PImage sorted;

void setup() {
  size(400, 200);

  // img = loadImage("Joker.jpg");
  img = loadImage("Colorful1.jpg");
  // img = loadImage("Colorful2.jpg");
  // img = loadImage("Smoke.jpg");

  sorted = createImage(img.width, img.height, RGB);
  sorted = img.get();

  sorted.loadPixels();

  for (int i = 1; i < sorted.pixels.length; i++) {
    for (int j = sorted.pixels.length - 1; j >= i; j--) {
      if (brightness(sorted.pixels[j - 1]) > brightness(sorted.pixels[j])) {
        color temp = sorted.pixels[j - 1];
        sorted.pixels[j - 1] = sorted.pixels[j];
        sorted.pixels[j] = temp;
      }
    }
  }

  sorted.updatePixels();
}

void draw() {
  image(img, 0, 0);
  image(sorted, img.width, 0);
}
