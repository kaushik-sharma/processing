Snake snake;
Apple apple;
ArrayList<Poison> poisons;
int grid, scl, dir, score, best;
int[] dirX = {0, 0, 1, -1}, dirY = {1, -1, 0, 0};
boolean gameOver;

void setup() {
  size(600, 600);
  scl = 25;
  grid = width / scl;
  newGame();
}

void draw() {
  background(255);  

  //stroke(0);
  //for (int i = 0; i < grid; i++) {
  //  line(0, i * scl, width, i * scl);
  //}
  //for (int i = 0; i < grid; i++) {
  //  line(i * scl, 0, i * scl, height);
  //}

  snake.update();
  snake.check();
  snake.show();

  apple.show();

  for (Poison poison : poisons) {
    poison.show();
  }

  best = max(score, best);
  fill(0);
  textSize(scl);
  textFont(createFont("Arial", scl));
  textAlign(LEFT);
  text("Score: " + score, scl, scl);
  textAlign(RIGHT);
  text("Best: " + best, (grid - 2) * scl, scl);
  textAlign(LEFT);
  text("Health: " + snake.health, scl * 10, scl);

  if (gameOver) {
    textSize(scl * 2);
    textAlign(CENTER, CENTER);
    text("GAME OVER\nPress space", grid / 2 * scl, grid / 2 * scl);
  }

  if (poisons.size() < 20) {
    if (frameCount % (60 * 8) == 0) {
      poisons.add(new Poison());
    }
  }
}

void newGame() {
  snake = new Snake();
  apple = new Apple();
  poisons = new ArrayList<Poison>();
  dir = 2;
  score = 0;
  gameOver = false;
}

void keyPressed() {
  if (key == ' ') {
    newGame();
    return;
  }

  int newDir = key == 's' | keyCode == DOWN ? 0 : 
    key == 'w' | keyCode == UP ? 1 : 
    key == 'd' | keyCode == RIGHT ? 2 : 
    key == 'a' | keyCode == LEFT ? 3 : -1;

  if (newDir == -1) {
    return;
  }

  if (snake.pos.size() <= 1 | !(snake.pos.get(1).x == snake.pos.get(0).x + dirX[newDir]
    & snake.pos.get(1).y == snake.pos.get(0).y + dirY[newDir])) {
    dir = newDir;
  }
}
