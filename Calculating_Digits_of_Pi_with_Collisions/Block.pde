class Block {
  float x;
  float y;
  float w;
  float m;
  float v;

  Block(float x, float w, float m, float v) {
    this.x = x;
    this.y = height - w;
    this.w = w;
    this.m = m;
    this.v = v;
  }

  void update() {
    x += v;
  }

  void showSmall() {
    noStroke();
    fill(123, 45, 67);
    if (x < 0)
      rect(0, y, w, w);
    else
      rect(x, y, w, w);
  }

  void showBig() {
    noStroke();
    fill(123, 45, 67);
    if (x < block1.w)
      rect(block1.w, y, w, w);
    else
      rect(x, y, w, w);
  }

  boolean collide(Block b) {
    return this.x + this.w >= b.x;
  }

  float bounce(Block b) {
    return (this.m - b.m) / (this.m + b.m) * this.v + (2 * b.m) / (this.m + b.m) * b.v;
  }

  boolean hitWall() {
    return this.x <= 0;
  }
}