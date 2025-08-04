PImage imgOrg;
PImage imgGrey;

void setup() {
  size(1000, 500);

  imgOrg = loadImage("Colorful1.jpg");
  imgGrey = createImage(imgOrg.width, imgOrg.height, RGB);

  imgGrey.loadPixels();
  for (int i = 0; i < imgOrg.pixels.length; i++) {
    int red = int(red(imgOrg.pixels[i]));
    int green = int(green(imgOrg.pixels[i]));
    int blue = int(blue(imgOrg.pixels[i]));
    int rgbAvg = (red + green + blue) / 3;
    imgGrey.pixels[i] = color(rgbAvg);
  }
  imgGrey.updatePixels();
}

void draw() {
  background(255);
  image(imgOrg, 0, 0);
  image(imgGrey, imgOrg.width, 0);
}
