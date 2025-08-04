int totalCities = 11;
PVector[] cities;
int[] order;
long totalPermutations;
long count;
float recordDistance;
int[] bestEver;
float percent;
boolean finished;

void newCities() {
  cities = new PVector[totalCities];
  order = new int[totalCities];
  for (int i = 0; i < totalCities; i++) {
    cities[i] = new PVector(random(width / 2), random(height));
    order[i] = i;
  }

  float d = calcDistance(cities, order);
  recordDistance = d;
  bestEver = new int[totalCities];
  for (int i = 0; i < totalCities; i++) {
    bestEver[i] = order[i];
  }

  count = 1;
  percent = 0;
  finished = false;
  totalPermutations = factorial(totalCities);
}

void keyPressed() {
  if (key == ' ') {
    newCities();
  }
}

void setup() {
  size(800, 400);
  newCities();
}

void draw() {  
  background(0);

  for (int speed = 0; speed < 100000; speed++) {
    if (!finished) {
      float d = calcDistance(cities, order);
      if (d < recordDistance) {
        recordDistance = d;
        for (int i = 0; i < totalCities; i++) {
          bestEver[i] = order[i];
        }
      }
      percent = (float) count / totalPermutations * 100;
      nextOrder();
    }
  }

  beginShape();
  for (int i = 0; i < order.length; i++) {
    int n = bestEver[i];
    stroke(100, 250, 150);
    noFill();
    ellipse(cities[n].x, cities[n].y, 16, 16);
    vertex(cities[n].x, cities[n].y);
  }
  endShape();

  pushMatrix();
  translate(width / 2, 0);
  beginShape();
  for (int i = 0; i < order.length; i++) {
    int n = order[i];
    stroke(255);
    noFill();
    ellipse(cities[n].x, cities[n].y, 16, 16);
    vertex(cities[n].x, cities[n].y);
  }
  endShape();
  popMatrix();

  fill(255);
  textAlign(LEFT, TOP);
  text("Cities: " + totalCities + "\n" +
    "Permutations: " + totalPermutations + "\n" +
    "Completed: " + percent + "%", 0, 0, width, height);
}

// This is the lexical order algorithm
void nextOrder() {
  // STEP 1
  int largestI = -1;
  for (int i = 0; i < order.length - 1; i++) {
    if (order[i] < order[i + 1]) {
      largestI = i;
    }
  }
  if (largestI == -1) {
    finished = true;
  }

  // STEP 2
  int largestJ = -1;
  if (largestI > -1) {
    for (int j = 0; j < order.length; j++) {
      if (order[largestI] < order[j]) {
        largestJ = j;
      }
    }
  }

  // STEP 3
  if (largestI > -1 && largestJ > -1) {
    int temp = order[largestI];
    order[largestI] = order[largestJ];
    order[largestJ] = temp;
  }

  // STEP 4
  if (largestI > -1) {
    int[] endArray = mySplice(order, largestI + 1);
    endArray = myReverse(endArray);
    order = myConcat(order, endArray, largestI + 1);
  }

  count++;
}

int[] mySplice(int[] arr, int index) {
  int[] newArr = new int[arr.length - index];
  int i = 0;
  while (index < arr.length) {
    newArr[i++] = arr[index++];
  }
  arr = newArr;
  return arr;
}

int[] myReverse(int[] arr) {
  int first = 0;
  int last = arr.length - 1;
  while (first < last) {
    int temp = arr[first];
    arr[first] = arr[last];
    arr[last] = temp;
    first++;
    last--;
  }
  return arr;
}

int[] myConcat(int[] arr1, int[] arr2, int index) {
  int i = 0;
  while (index < arr1.length) {
    arr1[index++] = arr2[i++];
  }
  return arr1;
}

float calcDistance(PVector[] points, int[] order) {
  float sum = 0;
  for (int i = 0; i < order.length - 1; i++) {
    int cityAIndex = order[i];
    PVector cityA = points[cityAIndex];
    int cityBIndex = order[i + 1];
    PVector cityB = points[cityBIndex];
    float d = dist(cityA.x, cityA.y, cityB.x, cityB.y);
    sum += d;
  }
  return sum;
}

long factorial(int n) {
  if (n == 0 || n == 1) {
    return 1;
  } else {
    return n * factorial(n - 1);
  }
}
