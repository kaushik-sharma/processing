import processing.pdf.*;

void setup() {
  size(850, 1150, PDF, "Book_of_Pi_10M.pdf");
  background(255);

  PGraphicsPDF pdf = (PGraphicsPDF) g;
  String pi = loadStrings("Pi_10_Million.txt")[0];
  colorMode(HSB, 1.0);

  int rows = 100;
  int cols = 100;
  float w = (float) width / cols;
  float h = (float) height / rows;

  int page = 1;
  int i = 0;

  while (true) {
    for (float y = 0; y < height && i < pi.length(); y += h) {
      for (float x = 0; x < width && i < pi.length(); x += w) {
        int digit = int("" + pi.charAt(i++));
        float hue = digit / 10.0;
        noStroke();
        fill(hue, 1, 1);
        rect(x, y, w, h);
      }
    }
    println("Page " + page + " completed");
    if (i >= pi.length()) {
      break;
    }
    pdf.nextPage();
    page++;
  }

  println("Done");
}
