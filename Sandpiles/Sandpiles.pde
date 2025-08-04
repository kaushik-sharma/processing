int[][] sandpiles;

void setup() {
  size(600, 600);
  sandpiles = new int[width][height];
  sandpiles[width / 2][height / 2] = 1000000;
}

void draw() {
  render();
  for (int i = 0; i < 500; i++) {
    topple();
  }
}

void render() {
  loadPixels();
  for (int x = 0; x < width; x++) {
    for (int y = 0; y < height; y++) {
      int num = sandpiles[x][y];
      color c;
      if (num == 0)
        c = color(255, 255, 0);
      else if (num == 1)
        c = color(0, 185, 63);
      else if (num == 2)
        c = color(0, 104, 255);
      else if (num == 3)
        c = color(122, 0, 229);
      else
        c = color(255, 0, 0);
      pixels[x + y * width] = c;
    }
  }
  updatePixels();
}

void topple() {
  int[][] newSandpiles = new int[width][height];
  for (int x = 0; x < width; x++) {
    for (int y = 0; y < height; y++) {
      int num = sandpiles[x][y];
      if (num < 4) {
        newSandpiles[x][y] = sandpiles[x][y];
      }
    }
  }
  for (int x = 0; x < width; x++) {
    for (int y = 0; y < height; y++) {
      int num = sandpiles[x][y];
      if (num >= 4) {
        newSandpiles[x][y] += num - 4;
        if (x + 1 < width)
          newSandpiles[x + 1][y]++;
        if (x - 1 >= 0)
          newSandpiles[x - 1][y]++;
        if (y + 1 < height)
          newSandpiles[x][y + 1]++;
        if (y - 1 >= 0)
          newSandpiles[x][y - 1]++;
      }
    }
  }
  sandpiles = newSandpiles;
}
