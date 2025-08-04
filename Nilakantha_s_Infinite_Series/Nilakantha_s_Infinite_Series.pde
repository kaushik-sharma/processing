// 3.1415926535897932384626433832795

double pi = 3;
int plusminus = 1;

void setup() {
  for (int i = 2; i < 1500; i += 2) {
    if (plusminus == 1)
      pi = pi + ((double) 4 / (i * (i + 1) * (i + 2)));
    else
      pi = pi - ((double) 4 / (i * (i + 1) * (i + 2)));
    plusminus *= -1;
  }
  println(pi);
}