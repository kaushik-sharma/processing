ArrayList<Vehicle> vehicles;
ArrayList<PVector> food;
ArrayList<PVector> poison;

void reload() {
  vehicles = new ArrayList<Vehicle>();
  food = new ArrayList<PVector>();
  poison = new ArrayList<PVector>();

  for (int i = 0; i < 50; i++) {
    vehicles.add(new Vehicle(new PVector(random(width), random(height))));
  }
  for (int i = 0; i < 100; i++) {
    food.add(new PVector(random(width), random(height)));
  }
  for (int i = 0; i < 20; i++) {
    poison.add(new PVector(random(width), random(height)));
  }
}

void setup() {
  size(1200, 600, P2D);
  reload();
}

void draw() {
  background(50, 200, 100);

  for (int i = vehicles.size() - 1; i >= 0; i--) {
    vehicles.get(i).behaviors(food, poison);
    vehicles.get(i).update();
    vehicles.get(i).boundaries();
    vehicles.get(i).show();
    vehicles.get(i).clone();
    vehicles.get(i).dead();
  }

  for (int i = 0; i < food.size(); i++) {
    fill(255);
    noStroke();
    ellipse(food.get(i).x, food.get(i).y, 8, 8);
  }

  for (int i = 0; i < poison.size(); i++) {
    fill(0);
    noStroke();
    ellipse(poison.get(i).x, poison.get(i).y, 8, 8);
  }

  if (random(1) < 0.2) {
    food.add(new PVector(random(width), random(height)));
  }
  if (random(1) < 0.02) {
    poison.add(new PVector(random(width), random(height)));
  }

  stats();
  ramUsage();
}

void stats() {
  fill(255, 127);
  textSize(18);
  textAlign(LEFT, TOP);
  text("Vehicles = " + vehicles.size() + "\n" +
    "Food = " + food.size() + "\n" +
    "Poison = " + poison.size(), 
    0, 0, width, height);
}

void ramUsage() {
  float maxMemory = Runtime.getRuntime().maxMemory() / 1024.0 / 1024.0;
  float totalMemory = Runtime.getRuntime().totalMemory() / 1024.0 / 1024.0;
  float freeMemory = Runtime.getRuntime().freeMemory() / 1024.0 / 1024.0;
  float usedMemory = totalMemory - freeMemory;
  fill(255, 127);
  textSize(18);
  textAlign(LEFT, BOTTOM);
  text("Max Memory = " + round(maxMemory) + " MiB\n" +
    "Total Memory = " + round(totalMemory) + " MiB\n" +
    "Used Memory = " + round(usedMemory) + " MiB\n" +
    "Free Memory = " + round(freeMemory) + " MiB", 
    0, 0, width, height);
}

void keyPressed() {
  if (key == ' ') {
    reload();
  }
}
