class Cubie {
  PMatrix3D matrix;
  int x, y, z;
  Face faces[] = new Face[6];

  Cubie(PMatrix3D matrix, int x, int y, int z) {
    this.matrix = matrix;
    this.x = x;
    this.y = y;
    this.z = z;

    faces[0] = new Face(new PVector(0, 0, -1), color(0, 0, 255));
    faces[1] = new Face(new PVector(0, 0, 1), color(0, 255, 0));
    faces[2] = new Face(new PVector(0, -1, 0), color(255, 255, 255));
    faces[3] = new Face(new PVector(0, 1, 0), color(255, 255, 0));
    faces[4] = new Face(new PVector(-1, 0, 0), color(255, 100, 0));
    faces[5] = new Face(new PVector(1, 0, 0), color(255, 0, 0));
  }

  void turnFacesX(int dir) {
    for (Face face : faces) {
      face.turnX(dir * HALF_PI);
    }
  }

  void turnFacesY(int dir) {
    for (Face face : faces) {
      face.turnY(dir * HALF_PI);
    }
  }

  void turnFacesZ(int dir) {
    for (Face face : faces) {
      face.turnZ(dir * HALF_PI);
    }
  }

  void update(int x, int y, int z) {
    this.matrix.reset();
    this.matrix.translate(x, y, z);
    this.x = x;
    this.y = y;
    this.z = z;
  }

  void show() {
    pushMatrix();
    noFill();
    stroke(0);
    strokeWeight(0.05);
    applyMatrix(matrix);
    box(1);
    for (Face face : faces) {
      face.show();
    }
    popMatrix();
  }
}