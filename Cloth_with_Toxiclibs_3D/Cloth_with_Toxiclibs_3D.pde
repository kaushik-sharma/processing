import toxi.audio.*;
import toxi.color.*;
import toxi.color.theory.*;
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

int rows = 50;
int cols = 50;
float w = 10;

Particle[][] particles = new Particle[rows][cols];
ArrayList<Spring> springs;

VerletPhysics3D physics;

void setup() {
  size(600, 600, P3D);
  springs = new ArrayList<Spring>();
  physics = new VerletPhysics3D();
  Vec3D gravity = new Vec3D(0, 1, 0);
  ParticleBehavior3D gb = new GravityBehavior3D(gravity);
  physics.addBehavior(gb);

  float x = -250;
  for (int i = 0; i < rows; i++) {
    float z = -300;
    for (int j = 0; j < cols; j++) {
      Particle p = new Particle(x, -100, z);
      particles[i][j] = p;
      physics.addParticle(p);
      z += w;
    }
    x += w;
  }

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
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
  particles[cols - 1][0].lock();
  particles[0][rows - 1].lock();
  particles[cols - 1][rows - 1].lock();
}

void draw() {
  background(50);
  translate(width / 2, height / 2);
  physics.update();
  for (Spring s : springs) {
    s.display();
  }
}
