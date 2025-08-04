import toxi.audio.*;
import toxi.data.csv.*;
import toxi.data.feeds.*;
import toxi.data.feeds.util.*;
import toxi.doap.*;
import toxi.geom.*;
import toxi.geom.mesh.*;
import toxi.geom.mesh.subdiv.*;
import toxi.geom.mesh2d.*;
import toxi.geom.nurbs.*;
import toxi.image.util.*;
import toxi.math.*;
import toxi.math.conversion.*;
import toxi.math.noise.*;
import toxi.math.waves.*;
import toxi.music.*;
import toxi.music.scale.*;
import toxi.net.*;
import toxi.newmesh.*;
import toxi.nio.*;
import toxi.physics2d.*;
import toxi.physics2d.behaviors.*;
import toxi.physics2d.constraints.*;
import toxi.physics3d.*;
import toxi.physics3d.behaviors.*;
import toxi.physics3d.constraints.*;
import toxi.processing.*;
import toxi.sim.automata.*;
import toxi.sim.dla.*;
import toxi.sim.erosion.*;
import toxi.sim.fluids.*;
import toxi.sim.grayscott.*;
import toxi.util.*;
import toxi.util.datatypes.*;
import toxi.util.events.*;
import toxi.volume.*;

PImage img;

int rows = 40;
int cols = 40;

Particle[][] particles = new Particle[rows][cols];
ArrayList<Spring> springs;

float w = 10;

float zOff = 0;

VerletPhysics3D physics;

void setup() {
  size(800, 600, P3D);
  springs = new ArrayList<Spring>();

  physics = new VerletPhysics3D();
  Vec3D gravity = new Vec3D(0, 0.5, 0);
  GravityBehavior3D gb = new GravityBehavior3D(gravity);
  physics.addBehavior(gb);

  float x = -cols * (w / 2) - 100;
  for (int i = 0; i < cols; i++) {
    float y = -rows * (w / 2);
    for (int j = 0; j < rows; j++) {
      Particle p = new Particle(x, y, 0);
      particles[i][j] = p;
      physics.addParticle(p);
      y += w;
    }
    x += w;
  }

  for (int i = 0; i < cols; i++) {
    for (int j = 0; j < rows; j++) {
      Particle a = particles[i][j];

      if (i != cols - 1) {
        Particle b1 = particles[i + 1][j];
        Spring s1 = new Spring(a, b1);
        springs.add(s1);
        physics.addSpring(s1);
      }

      if (j != rows - 1) {
        Particle b2 = particles[i][j + 1];
        Spring s2 = new Spring(a, b2);
        springs.add(s2);
        physics.addSpring(s2);
      }
    }
  }

  particles[0][0].lock();
  particles[0][rows - 1].lock();

  img = loadImage("kitten.jpg");
}

void draw() {
  background(51);

  translate(width / 2, height / 2);

  physics.update();

  float xOff = 0;
  for (int i = 0; i < cols; i++) {
    float yOff = 0;
    for (int j = 0; j < rows; j++) {
      float windX = map(noise(xOff, yOff, zOff), 0, 1, 0, 3);
      float windZ = map(noise(xOff + 3000, yOff + 3000, zOff), 0, 1, -1, 1);
      Vec3D wind = new Vec3D(windX, 0, windZ);
      particles[i][j].addForce(wind);
      yOff += 0.1;
    }
    xOff += 0.1;
  }
  zOff += 0.1;

  noFill();
  noStroke();
  textureMode(NORMAL);
  for (int j = 0; j < rows - 1; j++) {
    beginShape(TRIANGLE_STRIP);
    texture(img);
    for (int i = 0; i < cols; i++) {
      float x1 = particles[i][j].x;
      float y1 = particles[i][j].y;
      float z1 = particles[i][j].z;
      float u = map(i, 0, cols - 1, 0, 1);
      float v1 = map(j, 0, rows - 1, 0, 1);
      vertex(x1, y1, z1, u, v1);
      float x2 = particles[i][j + 1].x;
      float y2 = particles[i][j + 1].y;
      float z2 = particles[i][j + 1].z;
      float v2 = map(j + 1, 0, rows - 1, 0, 1);
      vertex(x2, y2, z2, u, v2);
    }
    endShape();
  }

  stroke(255);
  strokeWeight(4);
  line(-cols * (w / 2) - 100, -rows * (w / 2), -cols * (w / 2) - 100, height);
}
