import peasy.*;
import peasy.org.apache.commons.math.*;
import peasy.org.apache.commons.math.geometry.*;

PeasyCam cam;

float angle;

Table table;

float r = 200;

PImage earth;
PShape globe;

void setup() {
  size(600, 600, P3D);
  earth = loadImage("earth.jpg");
  table = loadTable("https://earthquake.usgs.gov/earthquakes/feed/v1.0/summary/all_month.csv", "header");

  noStroke();
  globe = createShape(SPHERE, r);
  globe.setTexture(earth);

  cam = new PeasyCam(this, 1000);
}

void draw() {
  background(51);
  translate(width * 0.5, height * 0.5);

  lights();
  fill(200);
  noStroke();
  shape(globe);

  for (TableRow row : table.rows()) {
    float lat = row.getFloat("latitude");
    float lon = row.getFloat("longitude");
    float mag = row.getFloat("mag");

    float theta = radians(lat) + PI / 2;
    float phi = radians(lon) + PI;
    float x = r * sin(theta) * cos(phi);
    float y = r * sin(theta) * sin(phi);
    float z = r * cos(theta);  
    PVector pos = new PVector(x, y, z);

    float h = pow(10, mag);
    float maxh = pow(10, 7);
    h = map(h, 0, maxh, 10, 100);
    PVector xAxis = new PVector(1, 0, 0);
    float angleBet = PVector.angleBetween(xAxis, pos);
    PVector rAxis = xAxis.cross(pos);

    pushMatrix();
    translate(x, y, z);
    rotate(angleBet, rAxis.x, rAxis.y, rAxis.z);
    fill(255);
    box(h, 5, 5);
    popMatrix();
  }
}