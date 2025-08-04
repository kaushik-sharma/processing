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

  for (int i = 0; i < sorted.pixels.length - 1; i++) {
    int c = i;
    color temp = sorted.pixels[i];
    boolean exchange = false;
    for (int j = i + 1; j < sorted.pixels.length; j++) {
      if (hue(sorted.pixels[j]) < hue(temp)) {
        c = j;
        temp = sorted.pixels[j];
        exchange = true;
      }
    }
    if (exchange) {
      sorted.pixels[c] = sorted.pixels[i];
      sorted.pixels[i] = temp;
    }
  }

  sorted.updatePixels();
}

void draw() {
  image(img, 0, 0);
  image(sorted, img.width, 0);
}
