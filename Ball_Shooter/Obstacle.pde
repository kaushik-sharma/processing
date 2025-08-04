class Obstacle {

  private float x;
  private float y;
  private int radius = 50;

  public Obstacle(float x, float y) {
    this.x = x;
    this.y = y;
  }

  public float getX() {
    return this.x;
  }

  public void setX(float x) {
    this.x = x;
  }

  public float getY() {
    return this.y;
  }

  public void setY(float y) {
    this.y = y;
  }

  public float getRadius() {
    return this.radius;
  }

  public void show() {
    noStroke();
    fill(0);
    ellipse(this.x, this.y, this.radius * 2, this.radius * 2);
  }

  public void move() {
    if (!gameover) {
      this.y += 2;
    }
  }

  public void checkCollisionWithGround() {
    if (!gameover) {
      float distance = dist(this.x, this.y, this.x, height);
      if (distance <= this.radius) {
        gameover = true;
      }
    }
  }
}
