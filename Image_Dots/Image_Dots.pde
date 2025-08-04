PImage original;
PImage modified;
int scale = 10;
Dot[][] board;

void setup() {
  size(1200, 600);
  
  original = loadImage("Untitled.png");
  modified = original;
  
  int gridSize = original.width / scale;  
  board = new Dot[gridSize][gridSize];
  
  for (int i = 0; i < gridSize; i++) {
      for (int j = 0; j < gridSize; j++) {
        PImage tempImage = createImage(scl, scl, RGB);
        int tempIndex = 0;
        for (int k = 0; k < scl; k++) {
          for (int l = 0; l < scl; l++) {
            int index = (l + image.width * k) + (j * scl) + (i * image.width * scl);
            tempImage.pixels[tempIndex++] = image.pixels[index];
          }
        }
        if (i == grid - 1 && j == grid - 1) {
          tempImage = null;
        }
        PVector pos = new PVector(i, j);
        this.cells[i][j] = new Cell(tempImage, pos, pos);
      }
    }
}

void draw() {
  background(255);
  image(original, 0, 0);
  image(modified, original.width, 0);
}
