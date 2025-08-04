Rectangle r1 = new Rectangle(color(255, 0, 0), 0, 0);
Rectangle r2 = new Rectangle(color(0, 255, 0), 500, 0);
Rectangle r3 = new Rectangle(color(0, 0, 255), 0, 500);
Rectangle r4 = new Rectangle(color(255, 0, 255), 500, 500);

ArrayList<Integer> gameSequence = new ArrayList<Integer>();
ArrayList<Integer> userSequence = new ArrayList<Integer>();
int level = 0;
boolean gameover = false;
int r1StartTime = 0;
int r2StartTime = 0;
int r3StartTime = 0;
int r4StartTime = 0;

void setup() {
  size(1000, 1000);
  nextSequence();
}

void draw() {
  background(255);

  r1.show();
  r2.show();
  r3.show();
  r4.show();

  if (millis() - r1StartTime >= 250) {
    r1.hasBeenClicked = false;
  }
  if (millis() - r2StartTime >= 250) {
    r2.hasBeenClicked = false;
  }
  if (millis() - r3StartTime >= 250) {
    r3.hasBeenClicked = false;
  }
  if (millis() - r4StartTime >= 250) {
    r4.hasBeenClicked = false;
  }

  if (gameover) {
    noStroke();
    fill(255);
    rect(0, 0, width, height);

    stroke(0);
    fill(0);
    textSize(64);
    text("Gameover!", width / 2 - 150, height / 2);
  }
}

void mousePressed() {
  if (mouseX > 0 && mouseX < 500 && mouseY > 0 && mouseY < 500) {
    if (!r1.hasBeenClicked) {
      userSequence.add(0);
      r1.hasBeenClicked = true;
      r1StartTime = millis();
    }
  } else if (mouseX > 500 && mouseX < 1000 && mouseY > 0 && mouseY < 500) {
    if (!r2.hasBeenClicked) {
      userSequence.add(1);
      r2.hasBeenClicked = true;
      r2StartTime = millis();
    }
  } else if (mouseX > 0 && mouseX < 500 && mouseY > 500 && mouseY < 1000) {
    if (!r3.hasBeenClicked) {
      userSequence.add(2);
      r3.hasBeenClicked = true;
      r3StartTime = millis();
    }
  } else if (mouseX > 500 && mouseX < 1000 && mouseY > 500 && mouseY < 1000) {
    if (!r4.hasBeenClicked) {
      userSequence.add(3);
      r4.hasBeenClicked = true;
      r4StartTime = millis();
    }
  }

  if (checkEqual(userSequence, gameSequence)) {
    userSequence = new ArrayList<Integer>();
    level++;
    nextSequence();
  } else {
    gameover = true;
  }
}

void nextSequence() {
  gameSequence.add(floor(random(4)));
  println(gameSequence);
}

boolean checkEqual(ArrayList<Integer> list1, ArrayList<Integer> list2) {
  if (list1.size() != list2.size()) {
    return false;
  }
  for (int i = 0; i < list1.size(); i++) {
    if (list1.get(i) != list2.get(i)) {
      return false;
    }
  }
  return true;
}
