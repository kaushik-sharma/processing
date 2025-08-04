Puck puck;
Paddle left;
Paddle right;

int leftScore = 0;
int rightScore = 0;

void setup() {
  size(600, 400);

  puck = new Puck();

  left = new Paddle(true);
  right = new Paddle(false);
}

void draw() {
  background(0);

  stroke(255, 100);
  strokeWeight(3);
  line(width / 2, 0, width / 2, height);

  puck.checkPaddleLeft(left);
  puck.checkPaddleRight(right);

  left.update();
  right.update();
  left.show();
  right.show();

  puck.update();
  puck.edges();
  puck.show();

  fill(255);
  textSize(32);
  textAlign(LEFT);
  text(leftScore, 32, 40);
  textAlign(RIGHT);
  text(rightScore, width - 64, 40);
}

void keyReleased() {
  left.move(0);
  right.move(0);
}

void keyPressed() {
  if (key == 'a') {
    left.move(-10);
  } else if (key == 'z') {
    left.move(10);
  }

  if (key == 'k') {
    right.move(-10);
  } else if (key == 'm') {
    right.move(10);
  }
}