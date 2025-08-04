void setup() {
  size(400, 400);

  String loremIpsum = "";

  int sentences = 50;

  for (int i = 0; i < sentences; i++) {
    String sentence = "";
    int words = round(random(5, 15));
    for (int j = 0; j < words; j++) {
      String word = "";
      int wordLen = round(random(3, 8));
      for (int k = 0; k < wordLen; k++) {
        char ch;
        if (j == 0 && k == 0) {
          ch = (char) round(random(65, 90));
        } else {
          ch = (char) round(random(97, 122));
        }
        word += ch;
      }
      if (j == words - 1) {
        word += ". ";
      } else {
        word += " ";
      }
      sentence += word;
    }
    loremIpsum += sentence;
  }

  loremIpsum = "Lorem ipsum dolor sit amet, " 
    + loremIpsum.substring(0, 1).toLowerCase() 
    + loremIpsum.substring(1, loremIpsum.length());

  println(loremIpsum);
}

void draw() {
  background(255);
}
