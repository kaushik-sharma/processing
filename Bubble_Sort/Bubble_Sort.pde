ArrayList<Line> lines;
ArrayList<Dot> dots;
int i = 0;
int j = 0;
boolean doneY = false;

void setup() {
  fullScreen(P2D);

  //lines = new ArrayList<Line>();
  //for (int i = 0; i < width; i++) {
  //  lines.add(new Line());
  //}

  dots = new ArrayList<Dot>();
  for (int i = 0; i < width; i++) {
    dots.add(new Dot());
  }
}

void draw() {
  background(0);

  //for (int n = 0; n < 1000; n++) {
  //  Line l1 = lines.get(j);
  //  Line l2 = lines.get(j + 1);
  //  if (l1.h > l2.h) {
  //    l1.swap(l2);
  //  }
  //  j++;
  //  if (!(j < lines.size() - 1 - i)) {
  //    i++;
  //    if (!(i < lines.size())) {
  //      println("Finished");
  //      noLoop();
  //      break;
  //    }
  //    j = 0;
  //  }
  //}

  //for (int i = 0; i < lines.size(); i++) {
  //  Line l = lines.get(i);
  //  l.show(i);
  //}

  if (!doneY) {
    for (int n = 0; n < 1000; n++) {
      Dot d1 = dots.get(j);
      Dot d2 = dots.get(j + 1);
      if (d1.y < d2.y) {
        d1.swapY(d2);
      }
      j++;
      if (j >= dots.size() - 1 - i) {
        i++;
        if (i >= dots.size()) {
          doneY = true;
          i = j = 0;
          break;
        }
        j = 0;
      }
    }
  }

  if (doneY) {
    for (int n = 0; n < 1000; n++) {
      Dot d1 = dots.get(j);
      Dot d2 = dots.get(j + 1);
      if (brightness(d1.c) > brightness(d2.c)) {
        d1.swapC(d2);
      }
      j++;
      if (j >= dots.size() - 1 - i) {
        i++;
        if (i >= dots.size()) {
          println("Finished");
          noLoop();
          break;
        }
        j = 0;
      }
    }
  }

  for (int i = 0; i < dots.size(); i++) {
    Dot d = dots.get(i);
    d.show(i);
  }
}
