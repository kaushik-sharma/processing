PImage image;
PImage smaller;
PImage[] allImages;
float[] brightness;
PImage[] brightImages;

int scl = 5;
int w;
int h;

void setup() {
  size(500, 600);

  image = loadImage("Aiden-Pearce2.jpg");
  File[] files = listFiles(sketchPath("Data"));
  allImages = new PImage[files.length];
  brightness = new float[allImages.length];
  brightImages = new PImage[256];
  for (int i = 0; i < allImages.length; i++) {
    String filename = files[i].toString();
    allImages[i] = loadImage(filename);
    allImages[i].loadPixels();
    float avg = 0;
    for (int j = 0; j < allImages[i].pixels.length; j++) {
      float b = brightness(allImages[i].pixels[j]);
      avg += b;
    }
    avg /= allImages[i].pixels.length;
    brightness[i] = avg;
  }

  for (int i = 0; i < brightImages.length; i++) {
    float record = 256;
    for (int j = 0; j < brightness.length; j++) {
      float diff = abs(i - brightness[j]);
      if (diff < record) {
        record = diff;
        brightImages[i] = allImages[j];
      }
    }
  }

  w = image.width / scl;
  h = image.height / scl;
  smaller = createImage(w, h, RGB);
  smaller.copy(image, 0, 0, image.width, image.height, 0, 0, w, h);
}

void draw() {
  background(0);
  for (int x = 0; x < w; x++) {
    for (int y = 0; y < h; y++) {
      int index = x + y * w;
      color c = smaller.pixels[index];
      int imageIndex = int(brightness(c));
      image(brightImages[imageIndex], x * scl, y * scl, scl, scl);
    }
  }
}

File[] listFiles(String dir) {
  File file = new File(dir);
  if (file.isDirectory()) {
    return file.listFiles();
  } else {
    return null;
  }
}
