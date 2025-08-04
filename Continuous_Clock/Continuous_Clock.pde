int scale;
Watch watch;

void setup() {
  scale = int(0.02 * min(width, height));
  watch = new Watch();
  //size(600, 600);
  fullScreen();
}

void draw() {
  translate(0.5 * width, 0.5 * height);
  rotate(-HALF_PI);

  //background(255);
  background(0);

  watch.run();
  watch.show();
}

void keyPressed() {
  try {
    int value = Integer.parseInt(key + "");
    if (value == 1 || value == 2 || value == 3) {
      watch.faceId = value;
    }
  }
  catch (Exception e) {
  }
}
