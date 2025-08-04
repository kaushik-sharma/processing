class Obstacle {

  float w = 100;
  float h = 30;
  float x = random(width - w);
  float y = posY;
  float r = 10;
  color c = color(0, 255, 0);
  boolean landed = false;

  void show() {
    noStroke();
    fill(c);
    rect(x, y, w, h, r);
  }

  void moveDown() {
    y += 80;
  }
  
  void moveUp() {
    y -= 80;
  }

  boolean offScreen() {
    return y > height;
  }

  boolean lands(Doodler d) {
    if (d.x >= x && d.x <= x + w) {
      float dist = dist(d.x, d.y + d.h, x + w / 2, y);
      if (dist < 20)
        return true;
    }
    return false;
  }
}