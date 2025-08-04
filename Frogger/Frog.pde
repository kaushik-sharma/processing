class Frog extends Rectangle {

  Obstacle attached = null;

  Frog(float x, float y, float w) {
    super(x, y, w, w);
  }

  void attach(Obstacle log) {
    attached = log;
  }

  void update() {
    if (attached != null) {
      frog.x += attached.speed;
    }

    frog.x = constrain(x, 0, width - w);
  }

  void show() {
    fill(0, 255, 0);
    rect(x, y, w, w);
  }

  void move(float xDir, float yDir) {
    x += xDir * grid;
    y += yDir * grid;
    frog.attach(null);
  }
}