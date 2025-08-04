PImage img;
PImage sorted;

int i = 0;

void setup() {
  size(400, 200);

  //img = loadImage("Data/Joker.jpg");
  img = loadImage("Data/Colorful1.jpg");
  //img = loadImage("Data/Colorful2.jpg");
  //img = loadImage("Data/Smoke.jpg");

  sorted = createImage(img.width, img.height, RGB);
  sorted = img.get();
  sorted.loadPixels();
}

void draw() {
  for (int n = 0; n < 10; n++) {
    if (i < sorted.pixels.length - 1) {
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

      sorted.updatePixels();

      image(img, 0, 0);
      image(sorted, img.width, 0);

      i++;
    }
  }
}
