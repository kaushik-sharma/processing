class Lane extends Rectangle {

  Obstacle[] obstacles;  

  int type;
  int colLane;

  Lane(int index, int t, color cL) {
    super(0, index * grid, width, grid);
    type = t;
    obstacles = new Obstacle[0];
    colLane = cL;
  }

  Lane(int index, int t, int n, int len, float spacing, float speed, color cO, color cL) {
    super(0, index * grid, width, grid);
    type = t;
    obstacles = new Obstacle[n];
    float offset = random(0, 200);
    for (int i = 0; i < n; i++) {
      obstacles[i] = new Obstacle(offset + spacing * i, index * grid, grid * len, grid, speed, cO);
    }
    colLane = cL;
  }

  void check(Frog frog) {
    if (type == CAR) {
      for (Obstacle obstacle : obstacles) {
        if (frog.intersects(obstacle)) {
          resetGame();
        }
      }
    } else if (type == LOG) {
      boolean ok = false;
      for (Obstacle obstacle : obstacles) {
        if (frog.intersects(obstacle)) {
          ok = true;
          frog.attach(obstacle);
        }
      }
      if (!ok) {
        resetGame();
      }
    }
  }

  void run() {
    noStroke();
    fill(colLane);
    rect(x, y, w, h);
    for (Obstacle obstacle : obstacles) {
      obstacle.show();
      obstacle.update();
    }
  }
}
