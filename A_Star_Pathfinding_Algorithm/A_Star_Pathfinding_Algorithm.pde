int scale;
int rows;
int cols;
Spot[][] spots;
Spot start;
Spot end;
Spot current;
ArrayList<Spot> openSet;
ArrayList<Spot> closedSet;
ArrayList<Spot> path;

void settings() {
  scale = 15;
  rows = 60;
  cols = 120;
  size(cols * scale, rows * scale, P2D);
  smooth(8);
}

void setup() {
  spots = new Spot[rows][cols];
  openSet = new ArrayList<Spot>();
  closedSet = new ArrayList<Spot>();
  path = new ArrayList<Spot>();
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      spots[i][j] = new Spot(i, j);
    }
  }
  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      spots[i][j].addNeighbors();
    }
  }
  start = spots[0][0];
  end = spots[rows - 1][cols - 1];
  start.wall = false;
  end.wall = false;
  openSet.add(start);
}

void draw() {
  background(255);

  if (openSet.size() > 0) {
    int lowestIndex = 0;
    for (int i = 0; i < openSet.size(); i++) {
      if (openSet.get(i).f < openSet.get(lowestIndex).f) {
        lowestIndex = i;
      }
    }

    current = openSet.get(lowestIndex);

    if (current == end) {
      println("Done!");
      noLoop();
    } else {
      openSet.remove(current);
      closedSet.add(current);

      for (int i = 0; i < current.neighbors.size(); i++) {
        Spot neighbor = current.neighbors.get(i);
        if (!closedSet.contains(neighbor) && !neighbor.wall) {
          float tempG = current.g + heuristic(neighbor, current);
          boolean newPath = false;

          if (openSet.contains(neighbor)) {
            if (tempG < neighbor.g) {
              neighbor.g = tempG;
              newPath = true;
            }
          } else {
            neighbor.g = tempG;
            openSet.add(neighbor);
            newPath = true;
          }

          if (newPath) {
            neighbor.h = heuristic(neighbor, end);
            neighbor.f = neighbor.g + neighbor.h;
            neighbor.previous = current;
          }
        }
      }
    }
  } else {
    println("No Solution!");
    noLoop();
  }

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      spots[i][j].show(color(255));
    }
  }

  for (int i = 0; i < openSet.size(); i++) {
    openSet.get(i).show(color(0, 0, 255));
  }

  for (int i = 0; i < closedSet.size(); i++) {
    closedSet.get(i).show(color(255, 0, 0));
  }

  path = new ArrayList<Spot>();
  path.add(current);
  while (current.previous != null) {
    path.add(current.previous);
    current = current.previous;
  }

  for (int i = 0; i < path.size(); i++) {
    path.get(i).show(color(0, 255, 0));
  }
}

float heuristic(Spot a, Spot b) {
  return dist(a.i, a.j, b.i, b.j);
}
