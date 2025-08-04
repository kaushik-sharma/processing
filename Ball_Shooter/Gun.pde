class Gun {

  private float x;
  private float y;
  private int w = 20;
  private int h = 50;

  public Gun(float x, float y) {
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

  public float getW() {
    return this.w;
  }

  public float getH() {
    return this.h;
  }

  public void show() {
    noStroke();
    fill(0);
    rect(this.x, this.y, this.w, this.h);
  }
}
