Ball b;

void setup() {
  size(600, 400);
  b = new Ball();
}

void draw() {
  background(255);

  PVector gravity = new PVector(0, 0.3);
  gravity.mult(b.mass);
  b.applyForce(gravity);

  //PVector wind = new PVector(0.2, 0);
  //b.applyForce(wind);

  // Let's apply friction!
  if (mousePressed) {
    PVector drag = b.velocity.get();
    drag.normalize();  
    float c = -0.03;
    float speed = b.velocity.mag();

    drag.mult(c * speed * speed);
    b.applyForce(drag);
  }

  b.update();
  b.edges();
  b.display();
}