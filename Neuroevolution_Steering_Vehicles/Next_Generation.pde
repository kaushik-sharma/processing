void nextGeneration() {
  calculateFitness();
  for (int i = 0; i < TOTAL; i++) {
    population.add(pickOne());
  }
  savedParticles.clear();
}

Particle pickOne() {
  int index = 0;
  float rndFit = random(1);
  while (rndFit > 0) {
    rndFit -= savedParticles.get(index++).fitness;
  }
  index--;
  Particle particle = savedParticles.get(index);
  Particle child = new Particle(particle.brain);
  child.mutate();
  return child;
}

void calculateFitness() {
  for (Particle particle : savedParticles) {
    particle.calculateFitness();
  }
  float sum = 0;
  for (Particle particle : savedParticles) {
    sum += particle.fitness;
  }
  for (Particle particle : savedParticles) {
    particle.fitness /= sum;
  }
}