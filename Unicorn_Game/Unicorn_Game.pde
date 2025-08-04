Unicorn unicorn;
ArrayList<Train> trains;
boolean gameOver;
int highScore = 0;
int score = 0;

void newGame() {
  unicorn = new Unicorn();
  trains = new ArrayList<Train>();
  score = 0;
  gameOver = false;
}

void settings() {
  size(800, 450);
}

void setup() {
  newGame();
}

void draw() {
  if (!gameOver && random(1) < 0.0075) {
    trains.add(new Train());
  }

  background(255);

  unicorn.show();
  unicorn.move();
  unicorn.gravity();
  unicorn.collision();

  for (int i = trains.size() - 1; i >= 0; i--) {
    trains.get(i).show();
    trains.get(i).move();
    trains.get(i).checkOffScreen();
  }

  if (!gameOver && frameCount % 5 == 0) {
    score++;
  }

  textSize(18);
  textAlign(RIGHT, TOP);
  fill(0);
  text(score, width - 20, 0);
  fill(127);
  text("HI " + highScore, width - 100, 0);
}

void gameOver() {
  gameOver = true;
  highScore = score > highScore ? score : highScore;
}

void keyPressed() {
  if (key == ' ') {
    if (gameOver) {
      newGame();
    } else {
      unicorn.jump();
    }
  }
}
