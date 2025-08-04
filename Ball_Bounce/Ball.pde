class Ball {
  
  float r = 40;
  float posX = r * 2;
  float posY = 600 - r;
  color c = color(random(255), random(255), random(255));
  
  void show() {
    noStroke();
    fill(c);
    ellipse(posX, posY, r * 2, r * 2);
  }
}