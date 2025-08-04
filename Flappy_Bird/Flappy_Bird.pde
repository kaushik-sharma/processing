Bird bird;
ArrayList<Pipe> pipes;
boolean gameOver;

void setup() {
  size(600, 400);
  newGame();
}

void newGame() {
  bird = new Bird();
  pipes = new ArrayList<Pipe>();
  pipes.add(new Pipe());
  gameOver = false;
}

void draw() {
  background(255);

  bird.update();
  bird.show();

  for (int i = pipes.size() - 1; i >= 0; i--) {
    Pipe pipe = pipes.get(i);
    pipe.show();
    pipe.update();

    if (pipe.isOffScreen()) {
      pipes.remove(pipe);
    }

    if (pipe.hits(bird)) {
      gameOver = true;
    }
  } 

  if (frameCount % 100 == 0) {
    pipes.add(new Pipe());
  }
}

void keyPressed() {
  if (key == ' ') {
    bird.up();
  }
  if (key == 'n') {
    newGame(); 
  }
}
