float[][] field;
int rez = 5;
int rows;
int cols;
float increment = 0.1;
float zOff = 0;
OpenSimplexNoise noise;

void setup() {
  fullScreen(P2D);
  noise = new OpenSimplexNoise();
  rows = height / rez + 1;
  cols = width / rez + 1;
  field = new float[rows][cols];
}

void draw() {
  background(0);

  float yOff = 0;
  for (int i = 0; i < rows; i++) {
    float xOff = 0;
    for (int j = 0; j < cols; j++) {
      field[i][j] = (float) noise.eval(xOff, yOff, zOff);
      xOff += increment;
    }
    yOff += increment;
  }
  zOff += 0.01;

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      noStroke();
      fill(field[i][j] * 256);
      rect(j * rez, i * rez, rez, rez);
    }
  }

  for (int i = 0; i < rows - 1; i++) {
    for (int j = 0; j < cols - 1; j++) {
      float x = j * rez;
      float y = i * rez;
      PVector a = new PVector(x + rez * 0.5, y);
      PVector b = new PVector(x + rez, y + rez * 0.5);
      PVector c = new PVector(x + rez * 0.5, y + rez);
      PVector d = new PVector(x, y + rez * 0.5);
      int state = getState(ceil(field[i][j]), ceil(field[i + 1][j]), 
        ceil(field[i + 1][j + 1]), ceil(field[i][j + 1]));
      stroke(255);
      switch (state) {
      case 1:  
        line(c.x, c.y, d.x, d.y);
        break;
      case 2:  
        line(b.x, b.y, c.x, c.y);
        break;
      case 3:  
        line(b.x, b.y, d.x, d.y);
        break;
      case 4:  
        line(a.x, a.y, b.x, b.y);
        break;
      case 5:  
        line(a.x, a.y, d.x, d.y);
        line(b.x, b.y, c.x, c.y);
        break;
      case 6:  
        line(a.x, a.y, c.x, c.y);
        break;
      case 7:  
        line(a.x, a.y, d.x, d.y);
        break;
      case 8:  
        line(a.x, a.y, d.x, d.y);
        break;
      case 9:  
        line(a.x, a.y, c.x, c.y);
        break;
      case 10: 
        line(a.x, a.y, b.x, b.y);
        line(c.x, c.y, d.x, d.y);
        break;
      case 11: 
        line(a.x, a.y, b.x, b.y);
        break;
      case 12: 
        line(b.x, b.y, d.x, d.y);
        break;
      case 13: 
        line(b.x, b.y, c.x, c.y);
        break;
      case 14: 
        line(c.x, c.y, d.x, d.y);
        break;
      }
    }
  }
}

int getState(int a, int b, int c, int d) {
  return a * 8 + b * 4  + c * 2 + d * 1;
}
