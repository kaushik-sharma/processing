class Face {
  PVector normal;
  color col;

  Face(PVector normal, color col) {
    this.normal = normal;
    this.col = col;
  }

  void turnX(float angle) {
    PVector v2 = new PVector();
    v2.x = round(normal.x);
    v2.y = round(normal.y * cos(angle) - normal.z * sin(angle));
    v2.z = round(normal.y * sin(angle) + normal.z * cos(angle));
    normal = v2;
  }

  void turnY(float angle) {
    PVector v2 = new PVector();
    v2.x = round(normal.x * cos(angle) - normal.z * sin(angle));
    v2.y = round(normal.y);
    v2.z = round(normal.x * sin(angle) + normal.z * cos(angle));
    normal = v2;
  }

  void turnZ(float angle) {
    PVector v2 = new PVector();
    v2.x = round(normal.x * cos(angle) - normal.y * sin(angle));
    v2.y = round(normal.x * sin(angle) + normal.y * cos(angle));
    v2.z = round(normal.z);
    normal = v2;
  }

  void show() {
    pushMatrix();
    fill(col);
    noStroke();
    rectMode(CENTER);
    translate(0.5 * normal.x, 0.5 * normal.y, 0.5 * normal.z);
    if (abs(normal.x) > 0) {
      rotateY(HALF_PI);
    } else if (abs(normal.y) > 0) {
      rotateX(HALF_PI);
    }
    rect(0, 0, 1, 1);
    popMatrix();
  }
}