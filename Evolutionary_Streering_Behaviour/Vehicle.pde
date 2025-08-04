class Vehicle {

  private PVector position;
  private PVector acceleration;
  private PVector velocity;
  private float r;
  private float maxSpeed;
  private float maxForce;
  private float[] dna;
  private float health;
  private int gen;

  Vehicle() {
    this.acceleration = new PVector(0, 0);
    this.velocity = new PVector(0, -2);
    this.r = 10;
    this.maxSpeed = 5;
    this.maxForce = 0.5;
    this.health = 1;
  }

  Vehicle(PVector position) {
    this();
    this.position = position;
    this.dna = new float[4];
    this.dna[0] = random(-2, 2); // Food weight
    this.dna[1] = random(-2, 2); // Poison weight
    this.dna[2] = random(10, 100); // Food perception
    this.dna[3] = random(10, 100); // Poison perception
    this.gen = 1;
  }

  Vehicle(PVector position, float dna[], int gen) {
    this();
    this.position = position;
    this.dna = new float[4];
    for (int i = 0; i < 4; i++) {
      this.dna[i] = dna[i];
    }
    this.gen = gen;
  }

  void update() {
    this.velocity.add(this.acceleration);
    this.velocity.limit(this.maxSpeed);
    this.position.add(this.velocity);
    this.acceleration.mult(0);
    this.health -= 0.005;
  }

  void boundaries() {
    PVector desired = null;

    if (this.position.x < 0) {
      desired = new PVector(this.maxSpeed, this.velocity.y);
    } else if (this.position.x > width) {
      desired = new PVector(-this.maxSpeed, this.velocity.y);
    } else if (this.position.y < 0) {
      desired = new PVector(this.velocity.x, this.maxSpeed);
    } else if (this.position.y > height) {
      desired = new PVector(this.velocity.x, -this.maxSpeed);
    }

    if (desired != null) {
      desired.normalize();
      desired.mult(this.maxSpeed);
      PVector steer = PVector.sub(desired, this.velocity);
      steer.limit(this.maxForce);
      this.applyForce(steer);
    }
  }

  private void applyForce(PVector force) {
    this.acceleration.add(force);
  }

  private void behaviors(ArrayList<PVector> good, ArrayList<PVector> bad) {
    PVector steerG = this.search(good, 0.4, this.dna[2]);
    PVector steerB = this.search(bad, -1, this.dna[3]);
    steerG.mult(this.dna[0]);
    steerB.mult(this.dna[1]);
    this.applyForce(steerG);
    this.applyForce(steerB);
  }

  private PVector seek(PVector target) {
    PVector desired = PVector.sub(target, this.position);
    desired.setMag(this.maxSpeed);
    PVector steer = PVector.sub(desired, this.velocity);
    steer.limit(this.maxForce);
    this.applyForce(steer);
    return steer;
  }

  private void eat(ArrayList<PVector> list, int closest, float nutrition) {
    list.remove(closest);
    this.health += nutrition;
  }

  private PVector search(ArrayList<PVector> list, float nutrition, float perception) {
    float record = 999999999;
    PVector closest = null;
    for (int i = list.size() - 1; i >= 0; i--) {
      float d = this.position.dist(list.get(i));
      if (d < 5) {
        this.eat(list, i, nutrition);
      } else if (d < record && d < perception) {
        record = d;
        closest = list.get(i);
      }
    }
    if (closest != null) {
      return this.seek(closest);
    } else {
      return new PVector(0, 0);
    }
  }

  void dead() {
    if (this.health <= 0) {
      vehicles.remove(this);
    }
  }

  Vehicle clone() {
    if (this.health >= 3) {
      if (random(1) < 0.01) {
        float newDna[] = new float[4];
        newDna[0] = this.dna[0] + random(-0.1, 0.1);
        newDna[1] = this.dna[1] + random(-0.1, 0.1);
        newDna[2] = this.dna[2] + random(-5, 5);
        newDna[3] = this.dna[3] + random(-5, 5);
        vehicles.add(new Vehicle(this.position, newDna, this.gen + 1));
      }
    }
    return null;
  }

  void show() {
    float angle = this.velocity.heading() + PI / 2;
    color col = color(map(this.health, 0, 3, 0, 255));
    pushMatrix();
    translate(this.position.x, this.position.y);
    rotate(angle);
    noStroke();
    fill(col);
    triangle(0, -this.r * 2, -this.r, this.r * 2, this.r, this.r * 2);

    fill(255 - red(col));
    textSize(12);
    textAlign(CENTER, CENTER);
    text(this.gen, 0, 0);
    popMatrix();
  }
}
