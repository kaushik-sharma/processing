class Option {
  int id;
  int votes;
  float per;
  float arcStart;
  float arcEnd;
  color c = color(random(256), random(256), random(256));

  Option(int id) {
    this.id = id;
  }

  void calcPer() {
    int totalVotes = totalVotes();
    if (totalVotes > 0) {
      this.per = (float) this.votes / totalVotes * 100;
    }
  }

  void calcArc() {
    if (this.id == 1) {
      this.arcStart = -HALF_PI;
    } else {
      this.arcStart = options.get(this.id - 2).arcEnd;
    }
    this.arcEnd = map(this.per, 0, 100, this.arcStart, this.arcStart + TWO_PI);
  }

  void show(int pos) {
    noStroke();
    fill(this.c);
    rect(10, pos, map(this.per, 0, 100, 0, width / 2 - 10), 5);
    fill(0);
    textSize(10);
    text(this.id + ": " + floor(this.per) + "%  (" + this.votes + " votes)", 10, pos + 20);
    noStroke();
    fill(this.c);
    arc(0.75 * width, 0.5 * height, 400, 400, this.arcStart, this.arcEnd);
  }
}
