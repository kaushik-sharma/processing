class Watch {
  float secondAngle;
  float minuteAngle;
  float hour24Angle;
  float hour12Angle;
  color secondColor;
  color minuteColor;
  color hourColor;
  int faceId;

  Watch() {
    secondColor = color(255, 128, 128);
    minuteColor = color(48, 170, 221);
    hourColor = color(50, 200, 150);
    faceId = 1;
  }

  void run() {
    int second = second();
    int minute = minute();
    int hour = hour();
    long millisecondsSinceEpoch = System.currentTimeMillis();

    // Milliseconds passed since the start of a new minute
    long millis = second * 1000 + millisecondsSinceEpoch % 1000;
    secondAngle = map(millis, 0, 60000, 0, TWO_PI);

    // Milliseconds passed since the start of a new hour
    millis += minute * 60000;
    minuteAngle = map(millis, 0, 3600000, 0, TWO_PI);

    // Milliseconds passed since the start of a new day
    millis += hour * 3600000;
    hour24Angle = map(millis, 0, 86400000, 0, TWO_PI);
    if (hour > 12) {
      millis -= 43200000;
    }
    hour12Angle = map(millis, 0, 43200000, 0, TWO_PI);
  }

  void showFace1() {
    for (int i = 0; i < 60; i++) {
      int radius = 21 * scale;
      float x = radius * cos(map(i, 0, 60, 0, TWO_PI));
      float y = radius * sin(map(i, 0, 60, 0, TWO_PI));
      strokeWeight(0.2 * scale);
      stroke(minuteColor);
      if (i % 5 == 0) {
        strokeWeight(0.8 * scale);
        stroke(hourColor);
      }
      point(x, y);
    }

    float x = 10 * scale * cos(hour12Angle);
    float y = 10 * scale * sin(hour12Angle);
    strokeWeight(scale);
    stroke(hourColor);
    line(0, 0, x, y);

    x = 17 * scale * cos(minuteAngle);
    y = 17 * scale * sin(minuteAngle);
    strokeWeight(0.4 * scale);
    stroke(minuteColor);
    line(0, 0, x, y);

    x = 20 * scale * cos(secondAngle);
    y = 20 * scale * sin(secondAngle);
    strokeWeight(0.1 * scale);
    stroke(secondColor);
    line(0, 0, x, y);
  }

  void showFace2() {
    float x = 10 * scale * cos(hour12Angle);
    float y = 10 * scale * sin(hour12Angle);
    strokeWeight(scale);
    stroke(hourColor);
    line(0, 0, x, y);

    x = 17 * scale * cos(minuteAngle);
    y = 17 * scale * sin(minuteAngle);
    strokeWeight(0.4 * scale);
    stroke(minuteColor);
    line(0, 0, x, y);

    noFill();
    strokeWeight(0.2 * scale);
    stroke(secondColor);
    arc(0, 0, 40 * scale, 40 * scale, 0, secondAngle);
  }

  void showFace3() {
    noFill();
    strokeWeight(1.5 * scale);

    stroke(hourColor, 40);
    arc(0, 0, 32 * scale, 32 * scale, 0, TWO_PI);
    stroke(hourColor);
    arc(0, 0, 32 * scale, 32 * scale, 0, hour24Angle);

    stroke(minuteColor, 40);
    arc(0, 0, 36 * scale, 36 * scale, 0, TWO_PI);
    stroke(minuteColor);
    arc(0, 0, 36 * scale, 36 * scale, 0, minuteAngle);

    stroke(secondColor, 40);
    arc(0, 0, 40 * scale, 40 * scale, 0, TWO_PI);
    stroke(secondColor);
    arc(0, 0, 40 * scale, 40 * scale, 0, secondAngle);

    String hour = hour() < 10 ?  "0" + hour() : String.valueOf(hour());
    String minute = minute() < 10 ?  "0" + minute() : String.valueOf(minute());

    rotate(HALF_PI);
    textSize(150);
    textAlign(CENTER);
    fill(hourColor);
    text(hour + ":" + minute, 0, 0);
  }

  void show() {
    switch (faceId) {
    case 1:
      showFace1();
      break;
    case 2:
      showFace2();
      break;
    case 3:
      showFace3();
      break;
    }
  }
}
