ArrayList<Circle> circles;

void setup() {
  fullScreen();
  circles = new ArrayList<Circle>();
}

void draw() {
  background(255);

  int total = 10;
  int attempts = 0;
  while (total > 0) {
    Circle newCircle = generateNewCircle();
    if (newCircle != null) {
      circles.add(newCircle);
      total--;
    }
    attempts++;
    if (attempts > 1000) {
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
}

Circle generateNewCircle() {
  PVector pos = new PVector(random(width), random(height));

  for (Circle circle : circles) {
    float dist = dist(pos.x, pos.y, circle.pos.x, circle.pos.y);
    if (dist < circle.radius) {
      return null;
    }
  }

  return new Circle(new PVector(pos.x, pos.y));
}

void keyPressed() {
  if (key == ' ') {
    circles = new ArrayList<Circle>();
  }
}
