String result;

void toss() {
  if (random(1) < 0.5) {
    result = "Heads";
  } else {
    result = "Tails";
  }
}

void keyPressed() {
  if (key == ' ') {
    toss();
  }
}

void setup() {
  size(400, 400);
  toss();
}

void draw() {
  background(255);  
  if (result == "Heads") {
    fill(255, 0, 0);
  } else if (result == "Tails") {
    fill(0, 255, 0);
  }  
  noStroke();
  ellipse(width / 2, height / 2, 200, 200);
  fill(0);
  textSize(32);
  textAlign(CENTER, CENTER);
  text(result, width / 2, height / 2);
}
