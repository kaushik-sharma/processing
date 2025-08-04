int cols, rows;
float previous[][], current[][], damping;

void setup() {
  size(600, 300);
  rows = height;
  cols = width;
  previous = new float[rows][cols];
  current = new float[rows][cols];
  damping = 0.99;
}

void draw() {
  background(0);

  if (frameCount % 2 == 0) {
    int i = floor(random(1, height - 1));
    int j = floor(random(1, width - 1));
    previous[i][j] = 3000;
  }

  for (int i = 1; i < rows - 1; i++) {
    for (int j = 1; j < cols - 1; j++) {
      current[i][j] = (previous[i - 1][j] + previous[i + 1][j] +
        previous[i][j + 1] + previous[i][j - 1]) / 2 - current[i][j];
      current[i][j] *= damping;
    }
  }

  loadPixels();
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      pixels[j + i * cols] = color(current[i][j]);
    }
  }
  updatePixels();

  float temp[][] = previous;
  previous = current;
  current = temp;
}