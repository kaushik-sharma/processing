PImage image;
ArrayList<PVector> spots;
ArrayList<Circle> circles;

void setup() {
  size(1600, 800);
  image = loadImage("2017.jpg");
  image = convert(image);
  spots = new ArrayList<PVector>();
  for (int y = 0; y < image.height; y++) {
    for (int x = 0; x < image.width; x++) {
      int index = x + y * image.width;
      float brightness = brightness(image.pixels[index]);
      if (brightness >= 1) {
        spots.add(new PVector(x, y));
      }
    }
  }
  circles = new ArrayList<Circle>();
}

void draw() {
  background(0);

  int total = 100;
  int attempts = 0;
  while (total > 0) {
    Circle newCircle = generateNewCircle();
    if (newCircle != null) {
      circles.add(newCircle);
      total--;
    }
    attempts++;
    if (attempts > 1000000) {
      println("FINISHED");
      noLoop();
      break;
    }
  }

  for (Circle circle : circles) {
    circle.show();
    circle.checkStatus();
    circle.grow();
  }

  image(image, image.width, 0);
}

PImage convert(PImage img) {
  for (int i = 0; i < img.pixels.length; i++) {
    img.pixels[i] = brightness(img.pixels[i]) <= 127 ? color(0) : color(255);
  }
  return img;
}

Circle generateNewCircle() {
  int rnd = floor(random(spots.size()));
  PVector spot = spots.get(rnd);

  for (Circle circle : circles) {
    float dist = dist(spot.x, spot.y, circle.pos.x, circle.pos.y);
    if (dist < circle.radius + 2) {
      return null;
    }
  }

  return new Circle(spot);
}
