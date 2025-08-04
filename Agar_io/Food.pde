class Food {  
  float r, x, y;
  color c;

  Food() {
    this.r = 10;
    this.x = random(this.r, width - this.r);
    this.y = random(this.r, height - this.r);
    this.c = color(random(255), random(255), random(255));
  }

  void show() {
    noStroke();
    fill(this.c);
    ellipse(this.x, this.y, this.r * 2, this.r * 2);
  }
}