float angle = 0;
P4Vector[] points = new P4Vector[16];
float[][] projection = {
  {1, 0, 0}, 
  {0, 1, 0}
};

void setup() {
  size(600, 400, P3D);
  points[0] = new P4Vector(-0.5, -0.5, -0.5, 0.5);
  points[1] = new P4Vector(0.5, -0.5, -0.5, 0.5);
  points[2] = new P4Vector(0.5, 0.5, -0.5, 0.5);
  points[3] = new P4Vector(-0.5, 0.5, -0.5, 0.5);
  points[4] = new P4Vector(-0.5, -0.5, 0.5, 0.5);
  points[5] = new P4Vector(0.5, -0.5, 0.5, 0.5);
  points[6] = new P4Vector(0.5, 0.5, 0.5, 0.5);
  points[7] = new P4Vector(-0.5, 0.5, 0.5, 0.5);
  points[8] = new P4Vector(-0.5, -0.5, -0.5, -0.5);
  points[9] = new P4Vector(0.5, -0.5, -0.5, -0.5);
  points[10] = new P4Vector(0.5, 0.5, -0.5, -0.5);
  points[11] = new P4Vector(-0.5, 0.5, -0.5, -0.5);
  points[12] = new P4Vector(-0.5, -0.5, 0.5, -0.5);
  points[13] = new P4Vector(0.5, -0.5, 0.5, -0.5);
  points[14] = new P4Vector(0.5, 0.5, 0.5, -0.5);
  points[15] = new P4Vector(-0.5, 0.5, 0.5, -0.5);
}

void draw() {
  background(0);

  translate(width / 2, height / 2);
  rotateX(-PI / 2);

  PVector[] projected3D = new PVector[16];

  for (int i = 0; i < points.length; i++) {
    P4Vector v = points[i];

    float[][] rotationXY = {
      {cos(angle), -sin(angle), 0, 0}, 
      {sin(angle), cos(angle), 0, 0}, 
      {0, 0, 1, 0}, 
      {0, 0, 0, 1}
    };

    float[][] rotationXZ = {
      {cos(angle), 0, -sin(angle), 0}, 
      {0, 1, 0, 0}, 
      {sin(angle), 0, cos(angle), 0}, 
      {0, 0, 0, 1}
    };

    float[][] rotationZW = {
      {1, 0, 0, 0}, 
      {0, 1, 0, 0}, 
      {0, 0, cos(angle), -sin(angle)}, 
      {0, 0, sin(angle), cos(angle)}
    };

    P4Vector rotated = matmul(rotationXY, v, true);
    rotated = matmul(rotationZW, rotated, true);

    float distance = 1;
    float w = 1 / (distance - rotated.w);

    float[][] projection = {
      {w, 0, 0, 0}, 
      {0, w, 0, 0}, 
      {0, 0, w, 0}
    };

    PVector projected = matmul(projection, rotated);
    projected.mult(100);
    projected3D[i] = projected;

    //stroke(255);
    //strokeWeight(8);
    //noFill();
    //point(projected.x, projected.y, projected.z);

    //pushMatrix();
    //translate(projected.x, projected.y, projected.z);
    //rotateY(-angle);
    //textSize(18);
    //text(i, 0, 0);
    //popMatrix();
  }

  for (int i = 0; i < 4; i++) {
    connect(0, i, (i + 1) % 4, projected3D);
    connect(0, i + 4, (i + 1) % 4 + 4, projected3D);
    connect(0, i, i + 4, projected3D);
  }

  for (int i = 0; i < 4; i++) {
    connect(8, i, (i + 1) % 4, projected3D);
    connect(8, i + 4, (i + 1) % 4 + 4, projected3D);
    connect(8, i, i + 4, projected3D);
  }

  for (int i = 0; i < 8; i++) {
    connect(0, i, i + 8, projected3D);
  }

  angle = angle > 100 ? 0 : angle + 0.03;
}

void connect(int offset, int i, int j, PVector[] points) {
  PVector a = points[i + offset];
  PVector b = points[j + offset];
  strokeWeight(1);
  stroke(map(j, 0, 8, 0, 255), map(i, 0, 8, 0, 255), map(i, 0, 8, 0, 255));
  line(a.x, a.y, a.z, b.x, b.y, b.z);
}
