PImage img;
PImage sorted;

void setup() {
  size(400, 200);

  //img = loadImage("Joker.jpg");
  img = loadImage("Colorful1.jpg");
  //img = loadImage("Colorful2.jpg");
  //img = loadImage("Smoke.jpg");

  sorted = createImage(img.width, img.height, RGB);
  sorted = img.get();

  sorted.loadPixels();

  for (int i = 1; i < sorted.pixels.length; i++) {
    color temp = sorted.pixels[i];
    int j;
    for (j = i - 1; (j >= 0) && (hue(temp) < hue(sorted.pixels[j])); j--) {
      sorted.pixels[j + 1] = sorted.pixels[j];
    }
    sorted.pixels[j + 1] = temp;
  }

  sorted.updatePixels();
}

void draw() {
  image(img, 0, 0);
  image(sorted, img.width, 0);
}
