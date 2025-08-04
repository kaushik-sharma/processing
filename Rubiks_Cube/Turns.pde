void keyPressed() {
  if (key == ' ') {
    shuffleSequence();
    currentMove.start();
  }

  if (key == 'r') {
    currentMove = null;
    counter = 0;
    resetCube();
  }
}

void applyMove(char move) {
  switch(move) {
  case 'f':
    turnZ(1, 1);
    break;
  case 'F':
    turnZ(1, -1);
    break;
  case 'b':
    turnZ(-1, 1);
    break;
  case 'B':
    turnZ(-1, -1);
    break;
  case 'u':
    turnY(1, 1);
    break;
  case 'U':
    turnY(1, -1);
    break;
  case 'd':
    turnY(-1, 1);
    break;
  case 'D':
    turnY(-1, -1);
    break;
  case 'l':
    turnX(-1, 1);
    break;
  case 'L':
    turnX(-1, -1);
    break;
  case 'r':
    turnX(1, 1);
    break;
  case 'R':
    turnX(1, -1);
    break;
  }
}

void turnX(int index, int dir) {
  for (int i = 0; i < cube.length; i++) {
    Cubie qb = cube[i];
    if (qb.x == index) {
      PMatrix2D matrix = new PMatrix2D();
      matrix.rotate(dir * HALF_PI);
      matrix.translate(qb.y, qb.z);
      qb.update(round(qb.x), round(matrix.m02), round(matrix.m12));
      qb.turnFacesX(dir);
    }
  }
}

void turnY(int index, int dir) {
  for (int i = 0; i < cube.length; i++) {
    Cubie qb = cube[i];
    if (qb.y == index) {
      PMatrix2D matrix = new PMatrix2D();
      matrix.rotate(dir * HALF_PI);
      matrix.translate(qb.x, qb.z);
      qb.update(round(matrix.m02), round(qb.y), round(matrix.m12));
      qb.turnFacesY(dir);
    }
  }
}

void turnZ(int index, int dir) {
  for (int i = 0; i < cube.length; i++) {
    Cubie qb = cube[i];
    if (qb.z == index) {
      PMatrix2D matrix = new PMatrix2D();
      matrix.rotate(dir * HALF_PI);
      matrix.translate(qb.x, qb.y);
      qb.update(round(matrix.m02), round(matrix.m12), round(qb.z));
      qb.turnFacesZ(dir);
    }
  }
}