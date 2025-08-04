class Snake {
  ArrayList<PVector> pos;
  int health;

  Snake() {
    this.pos = new ArrayList<PVector>();
    this.pos.add(new PVector(5, 5));
    float x = this.pos.get(0).x + dirX[dir];
    float y = this.pos.get(0).y + dirY[dir];
    this.pos.add(0, new PVector(x, y));
    this.health = 100;
  }

  void show() {
    for (int i = 0; i < this.pos.size(); i++) {
      int alpha = round(map(i, 0, this.pos.size() - 1, 255, 100));
      noStroke();
      fill(0, 255, 0, alpha);
      rect(this.pos.get(i).x * scl, this.pos.get(i).y * scl, scl, scl);
    }
  }

  void update() {
    if (!gameOver) {
      if (frameCount % 5 == 0) {
        float x = this.pos.get(0).x + dirX[dir];
        float y = this.pos.get(0).y + dirY[dir];

        if (x < 0) {
          x += grid;
        } else if (y < 0) {
          y += grid;
        } else if (x > grid - 1) {
          x -= grid;
        } else if (y > grid - 1) {
          y -= grid;
        }

        this.pos.add(0, new PVector(x, y));
        this.pos.remove(this.pos.size() - 1);

        if (x == apple.pos.x && y == apple.pos.y) {
          score += 8;
          apple = new Apple();
          x = this.pos.get(0).x + dirX[dir];
          y = this.pos.get(0).y + dirY[dir];
          this.pos.add(0, new PVector(x, y));
        } else {
          if (poisons != null && poisons.size() > 0) {
            for (Poison poison : poisons) {
              if (x == poison.pos.x & y == poison.pos.y) {
                this.health -= 8;
                poisons.remove(poison);                
                break;
              }
            }
          }
        }
      }
    }
  }

  void check() {
    if (!gameOver) {
      for (int i = 1; i < this.pos.size(); i++) { 
        if (this.pos.get(0).x == this.pos.get(i).x & this.pos.get(0).y == this.pos.get(i).y) {
          gameOver = true;
          break;
        }
      }
      if (this.health <= 0) {
        gameOver = true;
      }
    }
  }
}