int scale;
int rows;
int cols;
ArrayList<Tile> tiles;
ArrayList<Tile> stack;
Tile current;

void settings() {
  scale = 20;
  rows = 40;
  cols = 80;
  size(cols * scale + 1, rows * scale + 1, P3D);
}

void setup() {
  tiles = new ArrayList<Tile>();
  stack = new ArrayList<Tile>();
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      int x = j * scale;
      int y = i * scale;
      tiles.add(new Tile(x, y));
    }
  }

  // 1. Make the initial tile the current tile and mark it as visited
  current = tiles.get(0);
  current.visited = true;
}

void draw() {
  background(255);

  for (Tile tile : tiles) {
    tile.show();
  }

  current.highlight();

  // 2. While there are unvisited tiles
  if (unvisitedCells()) {
    // 2.1 If the current tile has any neighbors which have not been visited
    if (unvisitedNeighbors(current) > 0) {
      // 2.1.1 Choose randomly one of the unvisited neighbors
      Tile next = chooseNeighbor(current);
      // 2.1.2 Push the current tile to the stack
      stack.add(current);
      // 2.1.3 Remove the wall between the current tile and the choosen tile
      removeWalls(current, next);
      // 2.1.4 Make the choosen tile the current tile and mark it as visited
      next.visited = true;
      current = next;
    }
    // 2.2 Else if stack is not empty
    else if (stack.size() > 0) {
      // 2.2.1 Pop a tile from the stack
      Tile tile = stack.remove(stack.size() - 1);
      // 2.2.2 Make it the current tile
      current = tile;
    }
  }
}

void removeWalls(Tile current, Tile next) {
  int x = current.x / scale - next.x / scale;
  if (x == 1) {
    current.walls[3] = false;
    next.walls[1] = false;
  } else if (x == -1) {
    current.walls[1] = false;
    next.walls[3] = false;
  }

  int y = current.y / scale - next.y / scale;
  if (y == 1) {
    current.walls[0] = false;
    next.walls[2] = false;
  } else if (y == -1) {
    current.walls[2] = false;
    next.walls[0] = false;
  }
}

boolean unvisitedCells() {
  for (Tile tile : tiles) {
    if (!tile.visited) {
      return true;
    }
  }
  return false;
}

int index(int i, int j) {
  return j + i * cols;
}

int unvisitedNeighbors(Tile current) {
  int count = 0;
  int i = current.y / scale;
  int j = current.x / scale;

  for (int iOff = -1, jOff = 0; iOff <= 0; iOff++) {
    if (i + iOff >= 0 && i + iOff < rows && j + jOff >= 0 && j + jOff < cols) {
      if (!tiles.get(index(i + iOff, j + jOff)).visited) {
        count++;
      }
    }
    jOff++;
  }

  for (int iOff = 1, jOff = 0; iOff >= 0; iOff--) {
    if (i + iOff >= 0 && i + iOff < rows && j + jOff >= 0 && j + jOff < cols) {
      if (!tiles.get(index(i + iOff, j + jOff)).visited) {
        count++;
      }
    }
    jOff--;
  }

  return count;
}

Tile chooseNeighbor(Tile current) {
  ArrayList<Integer> indices = new ArrayList<Integer>();
  int i = current.y / scale;
  int j = current.x / scale;

  for (int iOff = -1, jOff = 0; iOff < 1; iOff++) {
    if (i + iOff >= 0 && i + iOff < rows && j + jOff >= 0 && j + jOff < cols) {
      if (!tiles.get(index(i + iOff, j + jOff)).visited) {
        indices.add(index(i + iOff, j + jOff));
      }
    }
    jOff++;
  }

  for (int iOff = 1, jOff = 0; iOff > -1; iOff--) {
    if (i + iOff >= 0 && i + iOff < rows && j + jOff >= 0 && j + jOff < cols) {
      if (!tiles.get(index(i + iOff, j + jOff)).visited) {
        indices.add(index(i + iOff, j + jOff));
      }
    }
    jOff--;
  }

  return tiles.get(indices.get(floor(random(indices.size()))));
}
