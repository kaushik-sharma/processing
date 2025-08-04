//import processing.sound.*;

//SoundFile clack;
Block block1;
Block block2;
int collisions;
int digits;
int timeSteps;

void setup() {
  size(768, 480);
  //clack = new SoundFile(this, "clack.wav");
  digits = 6;
  digits = constrain(digits, 1, 10);
  timeSteps = 10000;
  block1 = new Block(100, 10, 1, 0);
  block2 = new Block(300, 100, block1.m * pow(100, digits - 1), -5.0 / timeSteps);
}

void draw() {
  background(200);

  //boolean collision = false;

  for (int i = 0; i < timeSteps; i++) {
    block1.update();
    block2.update();
    if (block1.collide(block2)) {
      collisions++;
      //collision = true;
      float newBlock1V = block1.bounce(block2);
      float newBlock2V = block2.bounce(block1);
      block1.v = newBlock1V;
      block2.v = newBlock2V;
    }
    if (block1.hitWall()) {
      collisions++;
      //collision = true;
      block1.v *= -1;
    }
  }

  //if (collision)
  //clack.play();

  block1.showSmall();
  block2.showBig();

  textSize(14);
  textAlign(RIGHT);
  text("Collisions: " + collisions, width, 14);
}