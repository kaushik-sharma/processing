ArrayList<Wall> walls;
Particle particle;
float xOff = 0;
float yOff = 10000;

int sceneW = 500;
int sceneH = 500;
float fov = 360;

void newWalls() {
  walls = new ArrayList<Wall>();
  for (int i = 0; i < 5; i++) {
    float x1 = random(sceneW);
    float y1 = random(sceneH);
    float x2 = random(sceneW);
    float y2 = random(sceneH);
    walls.add(new Wall(x1, y1, x2, y2));
  }
  walls.add(new Wall(-1, -1, sceneW, -1));
  walls.add(new Wall(sceneW, -1, sceneW, sceneH));
  walls.add(new Wall(sceneW, sceneH, -1, sceneH));
  walls.add(new Wall(-1, sceneH, -1, -1));
}

void settings() {
  size(sceneW * 2, sceneH);
}

void setup() {
  particle = new Particle();
  newWalls();
}

void draw() {
  background(0);
  fill(255);
  textSize(32);
  text(round(fov), 20, 50);

  for (Wall wall : walls) {
    wall.show();
  }

  if (keyPressed) {
    if (keyCode == LEFT) {
      particle.rotate(-0.02);
    } else if (keyCode == RIGHT) {
      particle.rotate(0.02);
    } else if (keyCode == UP) {
      particle.move(2);
    } else if (keyCode == DOWN) {
      particle.move(-2);
    }
  }

  //float xSpeed = map(noise(xOff), 0, 1, 0, width);
  //float ySpeed = map(noise(yOff), 0, 1, 0, height);
  //xOff += 0.005;
  //yOff += 0.005;
  //particle.update(xSpeed, ySpeed);
  //particle.rotate(0.01);

  particle.show();

  float scene[] = particle.look(walls);
  float w = (float) sceneW / scene.length;
  pushMatrix();
  translate(sceneW, 0);
  for (int i = 0; i < scene.length; i++) {
    color col = floor(map(scene[i] * scene[i], 0, sceneW * sceneW, 255, 0));
    float h = floor(map(scene[i], 0, sceneW, sceneH, 0));
    noStroke();
    fill(col);
    rectMode(CENTER);
    rect(i * w + w / 2, sceneH / 2, w+1, h);
  }
  popMatrix();
}

void mouseMoved() {
  //fov = map(mouseX, 0, width, 0, 360);
  //particle.changeFov();
}

void keyPressed() {
  if (key == ' ') {
    newWalls();
  }
}
