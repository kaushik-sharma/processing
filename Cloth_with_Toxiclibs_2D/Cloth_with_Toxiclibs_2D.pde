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

int rows = 40;
int cols = 40;
float w = 10;

Particle[][] particles;
ArrayList<Spring> springs;

VerletPhysics2D physics;

void setup() {
  size(600, 600);
  particles = new Particle[rows][cols];
  springs = new ArrayList<Spring>();
  physics = new VerletPhysics2D();
  Vec2D gravity = new Vec2D(0, 1);
  ParticleBehavior2D gb = new GravityBehavior2D(gravity);
  physics.addBehavior(gb);

  float y = 50;
  for (int i = 0; i < rows; i++) {
    float x = 100;
    for (int j = 0; j < cols; j++) {
      Particle p = new Particle(x, y);
      particles[i][j] = p;
      physics.addParticle(p);
      x += w;
    }
    y += w;
  }

  for (int i = 0; i < rows; i++) {
    for (int j = 0; j < cols; j++) {
      Particle a = particles[i][j];
      if (i != rows - 1) {
        Particle b2 = particles[i + 1][j];
        Spring s2 = new Spring(a, b2);
        springs.add(s2);
        physics.addSpring(s2);
      }
      if (j != cols - 1) {
        Particle b1 = particles[i][j + 1];
        Spring s1 = new Spring(a, b1);
        springs.add(s1);
        physics.addSpring(s1);
      }
    }
  }

  particles[0][0].lock();
  particles[0][cols - 1].lock();
}

void draw() {
  background(51);
  physics.update();
  for (Spring s : springs) {
    s.display();
  }
}
