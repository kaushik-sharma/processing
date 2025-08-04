class Blob {
  float r, x, y;
  color c;

  Blob() {
    this.r = 50;
    this.x = width / 2;
    this.y = height / 2;
    this.c = color(random(255), random(255), random(255));
  }

  void show() {
    noStroke();
    fill(this.c);
    ellipse(this.x, this.y, this.r * 2, this.r * 2);
  }

  void move(float x, float y) {
    this.x += x;
    this.y += y;
  }

  boolean eatsFood(Food food) {
    float dist = dist(this.x, this.y, food.x, food.y);
    return dist <= this.r + food.r;
  }

  void grow(Food food) {
    float blobArea = PI * this.r * this.r;
    float foodArea = PI * food.r * food.r;
    float newArea = blobArea + foodArea;
    this.r = sqrt(newArea / PI);
  }
}