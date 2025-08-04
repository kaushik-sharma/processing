int totalOptions;
ArrayList<Option> options;

void setup() {
  size(1000, 500);
  totalOptions = 9;
  options = new ArrayList<Option>();
  for (int i = 0; i < totalOptions; i++) {
    options.add(new Option(i + 1));
  }
}

void draw() {
  background(255);
  int pos = 50;
  for (Option option : options) {
    option.calcPer();
    option.calcArc();
    option.show(pos);
    pos += 50;
  }
}

int totalVotes() {
  int totalVotes = 0;
  for (Option option : options) {
    totalVotes += option.votes;
  }
  return totalVotes;
}

void keyPressed() {
  for (Option option : options) {
    if ((int) key - 48 == option.id) {
      option.votes++;
    }
  }
}
