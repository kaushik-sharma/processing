String txt;
float w, y;

void setup() {
  //size(1200, 600, P3D);
  fullScreen(P3D);
  String lines[] = loadStrings("Space.txt");
  txt = join(lines, '\n');
  w = width * 0.6;
  y = height * 0.5;
}

void draw() {
  background(0);
  translate(width / 2, height / 2);
  fill(238, 213, 75);
  textSize(width * 0.04);
  textAlign(CENTER);
  rotateX(radians(60));
  text(txt, w * 0.5, y, -w, height * 10);
  y -= 2;
}