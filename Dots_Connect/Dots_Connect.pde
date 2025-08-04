ArrayList<Particle> particles;

void setup() {
  //size(600, 600);
  fullScreen();
  particles = new ArrayList<Particle>();
  for (int i = 0; i < 50; i++) {
    particles.add(new Particle());
  }
}

void draw() {
  background(0);
  for (Particle particle : particles) {
    particle.move();
    particle.edges();
    particle.connect();
    particle.show();
  }
}
