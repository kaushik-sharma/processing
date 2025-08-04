Player player;
ArrayList<Tile> tiles;

int rows = 10;
int cols = 10;
int scl;

void setup() {
  size(601, 601);

  player = new Player();
  tiles = new ArrayList<Tile>();

  scl = width / rows;
  for (int i = 0; i < height; i += scl) {
    for (int j = 0; j < width; j += scl) {
      tiles.add(new Tile(i, j, scl));
    }
  }
}

void draw() {
  for (int i = 0; i < tiles.size(); i++) {
    Tile t = tiles.get(i);
    t.show();
  }
  
  player.show();
}