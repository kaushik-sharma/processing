PImage img;
PImage sorted;

void setup() {
  fullScreen();

  img = loadImage("Data/alpha_amalfi_coast.jpg");
  //img = loadImage("Data/Colorful1.jpg");
  //img = loadImage("Data/Colorful2.jpg");
  //img = loadImage("Data/Smoke.jpg");

  sorted = img.get();

  sorted.loadPixels();
  quickSort(0, sorted.pixels.length - 1);
  sorted.updatePixels();
}

void draw() {
  background(255);
  image(img, 0, 0, width / 2, height);
  image(sorted, width / 2, 0, width / 2, height);
}

void quickSort(int left, int right) {
  int i = left;
  int j = right;
  color x = sorted.pixels[(left + right) / 2];

  do {
    while ((brightness(sorted.pixels[i]) < brightness(x)) && (i < right)) {
      i++;
    }
    while ((brightness(x) < brightness(sorted.pixels[j])) && (j > left)) {
      j--;
    }
    if (i <= j) {
      color temp = sorted.pixels[i];
      sorted.pixels[i] = sorted.pixels[j];
      sorted.pixels[j] = temp;
      i++;
      j--;
    }
  } while (i <= j);

  if (left < j) {
    quickSort(left, j);
  }

  if (i < right) {
    quickSort(i, right);
  }
}
