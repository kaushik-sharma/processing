final int TOTAL = 250;
final float MR = 0.05;
final int LIFESPAN = 1000;
final int SIGHT = 50;

ArrayList<Boundary> bounds, checkpoints;
ArrayList<PVector> inside, outside;
ArrayList<Particle> population, savedParticles;
PVector start, end;
int speed;

OpenSimplexNoise noise;

void newPath() {
  noise = new OpenSimplexNoise(floor(random(100)));

  checkpoints = new ArrayList<Boundary>();
  inside = new ArrayList<PVector>();
  outside = new ArrayList<PVector>();
  int points = 50;
  int pathWidth = 60;
  for (float i = 0; i < points; i++) {
    float a = map(i, 0, points, 0, TWO_PI);
    float xoff = map(cos(a), -1, 1, 0, 4);
    float yoff = map(sin(a), -1, 1, 0, 4);
    float r = map((float) noise.eval(xoff, yoff), -1, 1, 100, height / 2);
    float x1 = width / 2 + (r - pathWidth / 2) * cos(a);
    float y1 = height / 2 + (r - pathWidth / 2) * sin(a);
    float x2 = width / 2 + (r + pathWidth / 2) * cos(a);
    float y2 = height / 2 + (r + pathWidth / 2) * sin(a);
    checkpoints.add(new Boundary(x1, y1, x2, y2));
    inside.add(new PVector(x1, y1));
    outside.add(new PVector(x2, y2));
  }

  bounds = new ArrayList<Boundary>();
  for (int i = 0; i < checkpoints.size(); i++) {
    PVector a1 = inside.get(i);
    PVector b1 = inside.get((i + 1) % checkpoints.size());
    PVector a2 = outside.get(i);
    PVector b2 = outside.get((i + 1) % checkpoints.size());
    bounds.add(new Boundary(a1.x, a1.y, b1.x, b1.y));
    bounds.add(new Boundary(a2.x, a2.y, b2.x, b2.y));
  }
  //PVector a = inside.get(inside.size() - 1);
  //PVector b = outside.get(outside.size() - 1);
  //bounds.add(new Boundary(a.x, a.y, b.x, b.y));

  start = checkpoints.get(0).midpoint();
  end = checkpoints.get(checkpoints.size() - 2).midpoint();
}

void newPopulation() {
  population = new ArrayList<Particle>();
  savedParticles = new ArrayList<Particle>();
  for (int i = 0; i < TOTAL; i++) {
    population.add(new Particle(null));
  }
}

void settings() {
  size(1200, 600);
}

void setup() {
  newPath();
  newPopulation();
}

void draw() {
  for (int n = 0; n < speed; n++) {
    for (Particle particle : population) {
      particle.update();
      particle.look(bounds);
      particle.check(checkpoints);
      particle.borders();
    }

    for (int i = population.size() - 1; i >= 0; i--) {
      Particle particle = population.get(i);
      if (particle.dead || particle.finished) {
        savedParticles.add(particle);
        population.remove(i);
      }
    }

    if (population.size() == 0) {
      nextGeneration();
      newPath();
    }
  }

  background(0);

  fill(0, 255, 0);
  noStroke();
  ellipse(start.x, start.y, 10, 10);
  ellipse(end.x, end.y, 10, 10);

  for (Boundary bound : bounds) {
    bound.show();
  }

  for (Particle particle : population) {
    particle.show();
  }
}

void mouseMoved() {
  speed = round(map(mouseX, 0, width, 1, 10));
}

void keyPressed() {
  if (key == ' ') {
    newPath();
    newPopulation();
  }
}