color c, n1, n2, n3, n4;
PImage buffer1, buffer2, coolingMap;
float ystart;

void coolingMap() {
  float increment = 0.02;

  coolingMap.loadPixels();

  float xoff = 0.0;
  float detail = map(mouseX, 0, width, 0.1, 0.6);
  noiseDetail(8, detail);

  for (int x = 0; x < width; x++) {
    xoff += increment; 
    float yoff = ystart;
    for (int y = 0; y < height; y++) {
      yoff += increment;
      float bright = noise(xoff, yoff) * 50;
      coolingMap.pixels[x + y * width] = color(bright);
    }
  }

  coolingMap.updatePixels();
  ystart += 4 * increment;
}

void fire(int rows) {
  buffer1.loadPixels();
  for (int i = 0; i < width; i++) {
    for (int j = height - rows; j < height; j++) {
      buffer1.pixels[i + j * width] = color(255);
    }
  }
  buffer1.updatePixels();
}

void setup() {
  size(500, 500);
  buffer1 = createImage(width, height, RGB);
  buffer2 = createImage(width, height, RGB);
  coolingMap = createImage(width, height, RGB);
}

void draw() {
  background(0);
  fire(10);
  buffer1.loadPixels();
  buffer2.loadPixels();
  for (int x = 1; x < width - 1; x++) {
    for (int y = 1; y < height - 1; y++) {
      n1 = buffer1.pixels[(x + 1) + y * height];
      n2 = buffer1.pixels[(x - 1) + y * height];
      n3 = buffer1.pixels[x + (y + 1) * height];
      n4 = buffer1.pixels[x + (y - 1) * height];

      c = coolingMap.pixels[x + y * height];

      float p = (brightness(n1) + brightness(n2) + brightness(n3) + brightness(n4)) / 4;
      p = p - brightness(c);

      if (p < 0)
        p = 0;

      buffer2.pixels[x + (y - 1) * height] = color(p);
    }
  }
  buffer1.updatePixels();
  buffer2.updatePixels();

  //image(coolingMap, 0, 0);
  image(buffer2, 0, 0);
  buffer1 = buffer2;  
  coolingMap();
}