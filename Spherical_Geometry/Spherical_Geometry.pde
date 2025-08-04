import peasy.*;
import peasy.org.apache.commons.math.*;
import peasy.org.apache.commons.math.geometry.*;

PeasyCam cam;

PVector[][] globe;
int total = 75;

float offset = 0;

float m = 0;
float mChange = 0;

float a = 1;
float b = 1;

float supershape(float theta, float m, float n1, float n2, float n3) {
  float part1 = (1 / a) * cos((theta / 4) * m);
  part1 = abs(part1);
  part1 = pow(part1, n2);

  float part2 = (1 / b) * sin((theta / 4) * m);
  part2 = abs(part2);
  part2 = pow(part2, n3);

  float radius = part1 + part2;
  radius = pow(radius, 1 / n1);
  radius = 1 / radius;

  return radius;
}

void setup() {
  size(600, 600, P3D);

  cam = new PeasyCam(this, 500);
  colorMode(HSB);

  globe = new PVector[total + 1][total + 1];
}

void draw() {
  m = map(sin(mChange), -1, 1, 0, 7);
  mChange += 0.05;

  background(0);
  noStroke();
  lights();

  float r = 200;  
  for (int i = 0; i < total + 1; i++) {
    float lat = map(i, 0, total, -HALF_PI, HALF_PI);
    float r1 = supershape(lat, m, 0.2, 1.7, 1.7);    
    for (int j = 0; j < total + 1; j++) {
      float lon = map(j, 0, total, -PI, PI);
      float r2 = supershape(lon, m, 0.2, 1.7, 1.7);      
      float x = r * r2 * cos(lon) * r1 * cos(lat);
      float y = r * r2 * sin(lon) * r1 * cos(lat);
      float z = r * r1 * sin(lat);
      globe[i][j] = new PVector(x, y, z);
    }
  }

  offset += 5;
  for (int i = 0; i < total; i++) {    
    float hu = map(i, 0, total, 0, 255 * 6);
    fill((hu + offset) % 255, 255, 255);
    beginShape(TRIANGLE_STRIP);
    for (int j = 0; j < total + 1; j++) {     
      PVector v1 = globe[i][j];
      vertex(v1.x, v1.y, v1.z);
      PVector v2 = globe[i + 1][j];
      vertex(v2.x, v2.y, v2.z);
    }
    endShape();
  }
}
