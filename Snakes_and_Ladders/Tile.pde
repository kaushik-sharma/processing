class Tile {
  
  int i;
  int j;
  int scl;
  color c = color(random(256));
  
  Tile(int i_, int j_, int scl_) {
      i = i_;
      j = j_;
      scl = scl_;
  }
  
  void show() {
    fill(c);
    stroke(0);
    rect(i, j, scl, scl);
  }
}