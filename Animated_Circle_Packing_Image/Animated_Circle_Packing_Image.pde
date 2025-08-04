PImage image;
ArrayList<Circle> circles;

void setup() {
  size(1600, 800);
  image = loadImage("kitten.jpg");
  circles = new ArrayList<Circle>();
}

void draw() {
  background(0);

  int total = 500;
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

Circle generateNewCircle() {
  PVector pos = new PVector(random(image.width), random(image.height));

  for (Circle circle : circles) {
    float dist = dist(pos.x, pos.y, circle.pos.x, circle.pos.y);
    if (dist < circle.radius + 2) {
      return null;
    }
  }

  int index = int(pos.x) + int(pos.y) * image.width;
  return new Circle(new PVector(pos.x, pos.y), image.pixels[index]);
}
