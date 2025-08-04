import processing.pdf.*;

void setup() {
  size(850, 1150, PDF, "Book_of_Pi_Text_10M.pdf");
  background(255);

  PGraphicsPDF pdf = (PGraphicsPDF) g;
  String pi = loadStrings("Pi_10_Million.txt")[0];

  int size = 12;
  fill(0);
  textAlign(LEFT);
  textSize(size);
  textFont(createFont("Courier", size));
  float w = size;
  float h = 1.2 * size;

  int page = 1;
  int i = 0;
  int margin = 100;

  while (true) {
    for (float y = margin; y < height - margin && i < pi.length(); y += h) {
      for (float x = margin; x < width - margin - w / 2 && i < pi.length(); x += w) {
        String str = "" + pi.charAt(i++);
        text(str, x + w / 2, y + h / 2);
      }
    }
    text(page, width / 2, height - 20);
    println("Page " + page + " completed");
    if (i >= pi.length()) {
      break;
    }
    pdf.nextPage();
    page++;
  }

  println("Done");
}
