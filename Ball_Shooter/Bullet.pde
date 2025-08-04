class Bullet {

  private float x;
  private float y;
  private int radius = 5;

  public Bullet(float x, float y) {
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
      this.y -= 12;
    }
  }

  public void checkCollision() {
    if (!gameover) {
      for (int i = obstacles.size() - 1; i >= 0; i--) {
        Obstacle obstacle = obstacles.get(i);
        float distance = dist(this.x, this.y, obstacle.getX(), obstacle.getY());
        if (distance <= this.radius + obstacle.getRadius()) {
          bullets.remove(this);
          obstacles.remove(obstacle);
          score++;
        }
      }
    }
  }

  public void checkOffScreen() {
    if (this.y < 0) {
      bullets.remove(this);
    }
  }
}
