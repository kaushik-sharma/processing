class Dot {
  PVector pos;
  color c;
  
  Dot(PVector pos, color c) {
    this.pos = pos;
    this.c = c;
  }
  
  void show() {
    noStroke();
    fill(c);
    rect(pos.x, pos.y, scale, scale, 0.5 * scale);
  }
}
