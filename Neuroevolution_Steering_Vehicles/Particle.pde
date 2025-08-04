float plDist(PVector p1, PVector p2, float x, float y) {
  float x1 = p1.x;
  float y1 = p1.y;
  float x2 = p2.x;
  float y2 = p2.y;

  float num = abs((y2 - y1) * x - (x2 - x1) * y + x2 * y1 - y2 * x1);
  float dem = dist(x1, y1, x2, y2);
  return num / dem;
}

class Particle {
  PVector pos, vel, acc;
  float sight, maxSpeed, maxForce;
  ArrayList<Ray> rays;
  NeuralNetwork brain;
  boolean dead, finished;
  float fitness;
  int index;
  int counter;
  Boundary goal;

  Particle(NeuralNetwork brain) {
    this.pos = start.copy();
    this.vel = new PVector();
    this.acc = new PVector();
    this.maxSpeed = 4;
    this.maxForce = 0.5;
    this.sight = SIGHT;
    this.rays = new ArrayList<Ray>();
    for (float a = -45; a < 45; a += 5) {
      this.rays.add(new Ray(this.pos, radians(a)));
    }
    this.dead = false;
    this.finished = false;
    this.fitness = 0;
    if (brain != null) {
      this.brain = brain.copy();
    } else {
      this.brain = new NeuralNetwork(this.rays.size(), this.rays.size(), 1);
    }
  }

  void borders() {
    if (!this.dead) {
      this.dead = this.pos.x < 0 || this.pos.x > width 
        || this.pos.y < 0 || this.pos.y > height;
    }
  }

  void mutate() {
    this.brain.mutate(MR);
  }

  void check(ArrayList<Boundary> checkpoints) {
    if (!this.finished) {
      this.goal = checkpoints.get(this.index);
      float d = plDist(this.goal.a, this.goal.b, this.pos.x, this.pos.y);
      if (d < 5) {
        this.index = (this.index + 1 ) % checkpoints.size();
        this.fitness++;
        this.counter = 0;
      }
    }
  }

  void applyForce(PVector force) {
    this.acc.add(force);
  }

  void update() {
    if (!dead && !finished) {
      this.pos.add(this.vel);
      this.vel.add(this.acc);
      this.vel.limit(this.maxSpeed);
      this.acc.set(0, 0);
      this.counter++;
      this.dead = this.counter > LIFESPAN;

      for (int i = 0; i < this.rays.size(); i++) {
        this.rays.get(i).rotate(this.vel.heading());
      }
    }
  }

  void calculateFitness() {
    this.fitness = pow(2, this.fitness);
  }

  void look(ArrayList<Boundary> bounds) {
    float inputs[] = new float[this.rays.size()];
    for (int i = 0; i < this.rays.size(); i++) {
      Ray ray = this.rays.get(i);
      PVector closest = null;
      float record = this.sight;
      for (Boundary bound : bounds) {
        PVector pt = ray.cast(bound);
        if (pt != null) {
          float d = PVector.dist(this.pos, pt);
          if (d < record && d < this.sight) {
            record = d;
            closest = pt;
          }
        }
      }

      if (!this.dead) {
        this.dead = record < 5;
      }

      inputs[i] = map(record, 0, this.sight, 1, 0);
    }

    float outputs[] = this.brain.feedForward(inputs);
    float angle = map(outputs[0], 0, 1, -PI, PI);
    angle += this.vel.heading();
    PVector steering = PVector.fromAngle(angle);
    steering.setMag(this.maxSpeed);
    steering.sub(this.vel);
    steering.limit(this.maxForce);
    this.applyForce(steering);
  }

  void show() {
    pushMatrix();
    translate(this.pos.x, this.pos.y);
    float heading = this.vel.heading();
    rotate(heading);
    stroke(255);
    fill(255, 50);
    rectMode(CENTER);
    rect(0, 0, 10, 5);
    popMatrix();
    if (this.goal != null) {
      this.goal.show();
    }
  }
}