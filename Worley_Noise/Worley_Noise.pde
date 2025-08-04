ArrayList<Point> points = new ArrayList<Point>();

void setup() {
  size(500, 500);
  for (int i = 0; i < 10; i++) {
    points.add(new Point());
  }
}

void draw() {
  background(0);

  loadPixels();
  for (int x = 0; x < height; x++) {
    for (int y = 0; y < width; y++) {
      int[] distances = new int[points.size()];
      for (int i = 0; i < points.size(); i++) {
        distances[i] = points.get(i).calc_dist(x, y);
      }
      distances = sort(distances);
      int i = 0;
      float noise = map(distances[i], 0, width, 0, 255);
      pixels[x + y * width] = color(noise);
    }
  }
  updatePixels();

  for (Point p : points) {
    p.move();
    p.show();
  }
}
