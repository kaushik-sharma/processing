class Rectangle {
  color c;
  int posX;
  int posY;
  boolean hasBeenClicked = false;

  Rectangle(color c, int posX, int posY) {
    this.c = c;
    this.posX = posX;
    this.posY = posY;
  }

  void show() {
    if (this.hasBeenClicked) {
      stroke(this.c);
      strokeWeight(10);
      noFill();
      rect(this.posX, this.posY, 500, 500, 500);
    } else {
      noStroke();
      fill(this.c);
      rect(this.posX, this.posY, 500, 500, 500);
    }
  }
}
