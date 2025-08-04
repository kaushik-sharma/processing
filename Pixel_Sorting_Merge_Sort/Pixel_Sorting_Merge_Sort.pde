PImage img;
PImage sorted;

void setup() {
  fullScreen();

  img = loadImage("alpha_amalfi_coast.jpg");
  //img = loadImage("Colorful1.jpg");
  //img = loadImage("Colorful2.jpg");
  //img = loadImage("Smoke.jpg");

  sorted = img.get();

  sorted.loadPixels();
  mergeSort(0, sorted.pixels.length - 1);
  sorted.updatePixels();
}

void draw() {
  background(255);
  image(img, 0, 0, width / 2, height);
  image(sorted, width / 2, 0, width / 2, height);
}

void mergeSort(int l, int r) {
  if (l < r) {
    int m = (l + r) / 2;
    mergeSort(l, m);
    mergeSort(m + 1, r);
    merge(l, m, r);
  }
}

void merge(int l, int m, int r) {
  int n1 = m - l + 1;
  int n2 = r - m;
  color[] L = new color[n1];
  color[] R = new color[n2];

  for (int i = 0; i < n1; i++) {
    L[i] = sorted.pixels[l + i];
  }
  for (int j = 0; j < n2; j++) {
    R[j] = sorted.pixels[m + 1 + j];
  }

  int i = 0;
  int j = 0;
  int k = l;

  while (i < n1 && j < n2) {
    if (brightness(L[i]) <= brightness(R[j])) {
      sorted.pixels[k++] = L[i++];
    } else {
      sorted.pixels[k++] = R[j++];
    }
  }

  while (i < n1) {
    sorted.pixels[k++] = L[i++];
  }
  while (j < n2) {
    sorted.pixels[k++] = R[j++];
  }
}
