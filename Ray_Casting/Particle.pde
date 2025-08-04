class Particle {
  PVector pos;
  ArrayList<Ray> rays;
  float heading;

  Particle() {
    this.pos = new PVector(sceneW / 2, sceneH / 2);
    this.heading = 0;
    this.rays = new ArrayList<Ray>();
    for (float a = -fov / 2; a < fov / 2; a += 1) {
      this.rays.add(new Ray(this.pos, radians(a)));
    }
  }

  void changeFov() {
    this.heading = 0;
    this.rays = new ArrayList<Ray>();
    for (float a = -fov / 2; a < fov / 2; a += 1) {
      this.rays.add(new Ray(this.pos, radians(a)));
    }
  }

  void posConstrain() {
    this.pos.x = constrain(this.pos.x, 0, sceneW);
    this.pos.y = constrain(this.pos.y, 0, sceneH);
  }

  void rotate(float angle) {
    this.heading += angle;
    int i = 0;
    for (float a = -fov / 2; a < fov / 2; a += 1) {
      Ray ray = this.rays.get(i);
      ray.setAngle(radians(a) + this.heading);
      this.rays.set(i, ray);
      i++;
    }
  }

  void move(float amt) {
    PVector vel = PVector.fromAngle(this.heading);
    vel.setMag(amt);
    this.pos.add(vel);
    this.posConstrain();
  }

  float[] look(ArrayList<Wall> walls) {
    float scene[] = new float[this.rays.size()];
    for (int i = 0; i < this.rays.size(); i++) {
      Ray ray = this.rays.get(i);
      PVector closest = null;
      float record = 999999999;
      for (Wall wall : walls) {
        PVector pt = ray.cast(wall);
        if (pt != null) {
          float d = PVector.dist(this.pos, pt);
          if (d < record) {
            record = d;
            closest = pt;
          }
        }
      }
      if (closest != null) {
        stroke(255, 100);
        line(this.pos.x, this.pos.y, closest.x, closest.y);
      }
      scene[i] = record;
    }
    return scene;
  }

  void update(float x, float y) {
    this.pos.set(x, y);
    this.posConstrain();
  }

  void show() {
    fill(255);
    ellipse(this.pos.x, this.pos.y, 4, 4);
    for (Ray ray : this.rays) {
      ray.show();
    }
  }
}