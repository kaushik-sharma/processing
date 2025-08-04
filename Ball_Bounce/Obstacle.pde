class Obstacle {
 
  float r = random(40, 80);
  float posX = ObstaclePos;
  float posY = height - r;
  color c = color(random(255), random(255), random(255));
  
  void show() {
   noStroke();
   fill(c);
   ellipse(posX, posY, r * 2, r * 2);
  }
  
  void update() {
   posX -= speed; 
  }
}