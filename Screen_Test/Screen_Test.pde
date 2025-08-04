long duration = getDuration(0, 10, 0); // In milliseconds

long getDuration(int hours, int minutes, int seconds) {
  long hoursMillis = hours * 60 * 60 * 1000;
  long minutesMillis = minutes * 60 * 1000;
  long secondsMillis = seconds * 1000;
  return hoursMillis + minutesMillis + secondsMillis;
}

void greyFlashes() {
  background(floor(random(256)));
}

void bwFlashes() {
  background(random(1) < 0.5 ? 0 : 255);
}

void rgbFlashes() {
  switch (floor(random(3))) {
  case 0:
    background(255, 0, 0);
    break;
  case 1:
    background(0, 255, 0);
    break;
  case 2:
    background(0, 0, 255);
    break;
  }
}

void colorFlashes() {
  background(floor(random(256)), floor(random(256)), floor(random(256)));
}

void greyPixels() {
  loadPixels();
  for (int i = 0; i < pixels.length; i++) {
    pixels[i] = color(floor(random(256)));
  }
  updatePixels();
}

void bwPixels() {
  loadPixels();
  for (int i = 0; i < pixels.length; i++) {
    pixels[i] = random(1) < 0.5 ? color(0) : color(255);
  }
  updatePixels();
}

void rgbPixels() {
  loadPixels();
  for (int i = 0; i < pixels.length; i++) {
    switch (floor(random(3))) {
    case 0:
      pixels[i] = color(255, 0, 0);
      break;
    case 1:
      pixels[i] = color(0, 255, 0);
      break;
    case 2:
      pixels[i] = color(0, 0, 255);
      break;
    }
  }
  updatePixels();
}

void colorPixels() {
  loadPixels();
  for (int i = 0; i < pixels.length; i++) {
    pixels[i] = color(floor(random(256)), floor(random(256)), floor(random(256)));
  }
  updatePixels();
}

void setup() {
  fullScreen();
}

void draw() {
  if (millis() < 1.0 / 8.0 * duration) {
    greyFlashes();
  }

  if (millis() > 1.0 / 8.0 * duration && millis() < 2.0 / 8.0 * duration) {
    bwFlashes();
  }

  if (millis() > 2.0 / 8.0 * duration && millis() < 3.0 / 8.0 * duration) {
    rgbFlashes();
  }

  if (millis() > 3.0 / 8.0 * duration && millis() < 4.0 / 8.0 * duration) {
    colorFlashes();
  }

  if (millis() > 4.0 / 8.0 * duration && millis() < 5.0 / 8.0 * duration) {
    greyPixels();
  }

  if (millis() > 5.0 / 8.0 * duration && millis() < 6.0 / 8.0 * duration) {
    bwPixels();
  }

  if (millis() > 6.0 / 8.0 * duration && millis() < 7.0 / 8.0 * duration) {
    rgbPixels();
  }

  if (millis() > 7.0 / 8.0 * duration && millis() < 8.0 / 8.0 * duration) {
    colorPixels();
  }

  if (millis() > duration) {
    exit();
  }
}
