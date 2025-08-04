class Brick {

  float r = 80;
  float posX = random(r, width - r);
  float posY = random(r, height - 400);
  float sides = 6;
  color c = color(random(255), random(255), random(255));

  void show() {
    pushMatrix();
    translate(posX, posY);
    beginShape();
    for (int i = 0; i < sides; i++) {
      float angle = map(i, 0, sides, 0, TWO_PI);
      float x = r * cos(angle);
      float y = r * sin(angle);
      fill(c);
      noStroke();
      vertex(x, y);
    }
    endShape(CLOSE);
    popMatrix();
  }

  boolean intersects(Brick other) {
    float distance = dist(posX, posY, other.posX, other.posY);
    return distance < r + other.r;
  }
}
