PImage image1;
PImage image2;

void keyPressed() {
  if (keyCode == UP) {
    image2.loadPixels();
    int index = 0;
    for (int i = image1.height - 1; i >= 0; i--) {
      for (int j = 0; j < image1.width; j++) {
        image2.pixels[index++] = image1.pixels[i * image1.width + j];
      }
    }
    image2.updatePixels();
  } else if (keyCode == RIGHT) {
    image2.loadPixels();
    int index = 0;
    for (int i = 0; i < image1.height; i++) {
      for (int j = image1.height - 1; j >= 0; j--) {
        image2.pixels[index++] = image1.pixels[i * image1.width + j];
      }
    }
    image2.updatePixels();
  }
}

void setup() {
  size(1000, 500);
  image1 = loadImage("joker.jpg");
  image2 = loadImage("joker.jpg");
}

void draw() {
  background(255);
  image(image1, 0, 0);
  image(image2, image1.width, 0);
}
