String pi;
PGraphics canvas;

void setup() {
  size(800, 800);
  canvas = createGraphics(8000, 8000);

  float rows = 1000;
  float cols = 1000;

  pi = loadStrings("Pi_1_Million.txt")[0];

  canvas.beginDraw();
  canvas.colorMode(HSB, 1.0);
  float w = canvas.width / cols;
  float h = canvas.height / rows;
  int index = 0;
  for (float y = 0; y < canvas.height; y += h) {
    for (float x = 0; x < canvas.width; x += w) {
      String s = "" + pi.charAt(index);
      int digit = int(s);
      float hue = digit / 10.0;
      canvas.noStroke();
      canvas.fill(hue, 1, 1);
      canvas.rect(x, y, w, h);
      fill(0);
      textAlign(CENTER, CENTER);
      text(digit, x + w / 2, y + h / 2);
      index++;
      if (index >= pi.length()) {
        index = pi.length() - 1;
      }
    }
  }
  canvas.endDraw();
  canvas.save("Poster_of_Pi.png");

  image(canvas, 0, 0, width, height);
}
