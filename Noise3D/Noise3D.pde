float increment = 0.01;
float zoff = 0;  
float zincrement = 0.2; 

OpenSimplexNoise noise;

void setup() {
  size(640, 400);
  noise = new OpenSimplexNoise();
}

void draw() {
  background(0);

  loadPixels();
  float yoff = 0;
  for (int y = 0; y < height; y++) {
    yoff += increment; 
    float xoff = 0;
    for (int x = 0; x < width; x++) {
      xoff += increment;
      float n = (float) noise.eval(xoff, yoff, zoff);
      float bright = map(n, -1, 1, 0, 255);
      pixels[x + y * width] = color(bright);
    }
  }
  updatePixels();

  zoff += zincrement;
}