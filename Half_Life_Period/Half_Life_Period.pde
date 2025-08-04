int value = 2000000000;
int arr[] = new int[1000];
int last;

void setup() {
  int a = value;
  int i = 0;
  arr[i++] = a;
  while (a > 1) {
    arr[i] = a / 2;
    a = arr[i]; 
    i++;
  }
  last = i;
  for (int j = 0; j < last; j++) {
    //println(arr[j]);
  }
  size(600, 600);
}

void draw() {
  background(255); 
  stroke(0);
  line(10, 50, 10, height - 100);
  line(10, height - 100, width - 50, height - 100);
  float posX[] = new float[last];
  float posY[] = new float[last];
  int indexX = 0, indexY = 0;
  int pos = 10;
  int i = 0;
  for (int j = 0; j < last; j++) {
    if (indexX > 0)
      posX[indexX] = posX[indexX - 1] + pos;
    else
      posX[indexX] = pos;
    posY[indexY] = height - map(arr[i++], 0, value, 100, height - 100);
    noStroke();
    fill(0, 255, 0);
    //ellipse(posX[indexX], posY[indexY], 5, 5);
    indexX++;
    indexY++;
  }
  indexX = 0;
  indexY = 0;
  for (int j = 0; j < last; j++) { 
    if (indexX > 0) {
      stroke(0, 255, 0);
      line(posX[indexX - 1], posY[indexY - 1], posX[indexX], posY[indexY]);
    }
    indexX++;
    indexY++;
  }
}