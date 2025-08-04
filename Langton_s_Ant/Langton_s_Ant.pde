int grid[][];
int x;
int y;
int dir;

int ANTUP = 0;
int ANTRIGHT = 1;
int ANTDOWN = 2;
int ANTLEFT = 3;

PImage ant;

void setup() {
  fullScreen();
  grid = new int[width][height];
  ant = createImage(width, height, RGB);
  ant.loadPixels();
  for (int i = 0; i < ant.pixels.length; i++) {
    ant.pixels[i] = color(255);
  }
  ant.updatePixels();
  x = width / 2;
  y = height / 2;
  dir = ANTLEFT;
}

void turnRight() {
  dir = dir + 1;
  if (dir > ANTLEFT) {
    dir = ANTUP;
  }
}

void turnLeft() {
  dir = dir - 1;
  if (dir < ANTUP) {
    dir = ANTLEFT;
  }
}

void moveForward() {
  if (dir == ANTUP) {
    y--;
  } else if (dir == ANTRIGHT) {
    x++;
  } else if (dir == ANTDOWN) {
    y++;
  } else if (dir == ANTLEFT) {
    x--;
  }

  if (x > width - 1) {
    x = 0;
  } else if (x < 0) {
    x = width - 1;
  }
  if (y > height - 1) {
    y = 0;
  } else if (y < 0) {
    y = height - 1;
  }
}

void draw() {
  background(255);

  ant.loadPixels();
  for (int i = 0; i < 1000; i++) {
    if (grid[x][y] == 0) {
      turnRight();
      grid[x][y] = 1;
    } else if (grid[x][y] == 1) {
      turnLeft();
      grid[x][y] = 0;
    }

    color col;
    if (grid[x][y] == 0) {
      col = color(255);
    } else {
      col = color(0);
    }
    ant.pixels[x + y * ant.width] = col;
    moveForward();
  }
  ant.updatePixels();

  image(ant, 0, 0);
}