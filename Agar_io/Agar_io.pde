Blob blob;
ArrayList<Food> food;
float zoom;

void settings() {
  size(800, 600);
}

void setup() {
  newGame();
}

void draw() {
  background(255, 228, 196);
  stroke(0, 255, 255);
  for (int x = 0; x < width; x += 20) {
    line(x, 0, x, height);
  }
  for (int y = 0; y < height; y += 20) {
    line(0, y, width, y);
  }

  translate(width / 2, height / 2);
  zoom = lerp(zoom, 64 / blob.r, 0.1);
  scale(zoom);
  translate(-blob.x, -blob.y);

  blob.show();

  for (int i = food.size() - 1; i >= 0; i--) {
    food.get(i).show();
    if (blob.eatsFood(food.get(i))) {
      blob.grow(food.get(i));
      food.remove(i);
    }
  }

  if (food.size() == 0) {
    fill(0);
    textSize(32);
    textAlign(CENTER);
    text("You Won!", width / 2, height / 2);
  }
}

void newGame() {
  blob = new Blob();
  food = new ArrayList<Food>();
  for (int i = 0; i < 20; i++) {
    food.add(new Food());
  }
  zoom = 10;
}

void keyPressed() {
  switch (key) {
  case 'w':
    blob.move(0, -10);
    break;
  case 's':
    blob.move(0, 10);
    break;
  case 'a':
    blob.move(-10, 0);
    break;
  case 'd':
    blob.move(10, 0);
    break;
  case ' ':
    newGame();
    break;
  }
}