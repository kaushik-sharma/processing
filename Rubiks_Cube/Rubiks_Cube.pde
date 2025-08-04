import peasy.*;
PeasyCam cam;

int dim = 3;
Cubie cube[];

Move allMoves[] = {
  new Move(1, 0, 0, 1), 
  new Move(1, 0, 0, -1), 
  new Move(-1, 0, 0, 1), 
  new Move(-1, 0, 0, -1), 

  new Move(0, 1, 0, 1), 
  new Move(0, 1, 0, -1), 
  new Move(0, -1, 0, 1), 
  new Move(0, -1, 0, -1), 

  new Move(0, 0, 1, 1), 
  new Move(0, 0, 1, -1), 
  new Move(0, 0, -1, 1), 
  new Move(0, 0, -1, -1)
};
ArrayList<Move> sequence;
Move currentMove;
int counter;

void resetCube() {
  cube = new Cubie[dim * dim * dim];
  for (int index = 0, x = -1; x <= 1; x++) {
    for (int y = -1; y <= 1; y++) {
      for (int z = -1; z <= 1; z++) {
        PMatrix3D matrix = new PMatrix3D();
        matrix.translate(x, y, z);
        cube[index++] = new Cubie(matrix, x, y, z);
      }
    }
  }
}

void shuffleSequence() {
  sequence = new ArrayList<Move>();
  for (int n = 0; n < 100; n++) {
    int index = floor(random(allMoves.length));
    Move move = allMoves[index];
    sequence.add(move);
  }
  counter = 0;
  currentMove = sequence.get(counter++);
}

void setup() {
  size(600, 600, P3D);
  cam = new PeasyCam(this, 400);
  resetCube();
}

void draw() {
  background(255, 200, 255);

  cam.beginHUD();
  fill(0);
  textSize(32);
  text(counter, 100, 100);
  cam.endHUD();

  scale(50);
  rotateX(-0.6);
  rotateY(-0.8);

  if (currentMove != null) {
    currentMove.update();
    if (currentMove.finished()) {
      if (counter < sequence.size()) {
        currentMove = sequence.get(counter++);
        currentMove.start();
      }
    }
  }

  for (int i = 0; i < cube.length; i++) {
    pushMatrix();
    if (currentMove != null) {
      if (abs(cube[i].x) > 0 && cube[i].x == currentMove.x) {
        rotateX(currentMove.angle);
      } else if (abs(cube[i].y) > 0 && cube[i].y == currentMove.y) {
        rotateY(-currentMove.angle);
      } else if (abs(cube[i].z) > 0 && cube[i].z == currentMove.z) {
        rotateZ(currentMove.angle);
      }
    }
    cube[i].show();
    popMatrix();
  }
}
