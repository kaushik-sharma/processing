class Ray {

  PVector pos = new PVector();
  float angle;

  Ray(float x, float y, float angle) {
    this.pos.x = x;
    this.pos.y = y;
    this.angle = angle;
  }

  void rotate(float offset) {
    this.angle += offset;
  }

  void march(ArrayList<Obstacle> blobs) {
    PVector current = this.pos.copy();
    while (true) {
      float record = 999999;
      Obstacle closestBlob = null;
      for (Obstacle blob : blobs) {
        float d = signedDistance(current, blob.pos, blob.r);
        if (d < record) {
          record = d;
          closestBlob = blob;
        }
      }

      if (record < 1) {
        if (closestBlob != null) {
          closestBlob.highlight();
        }
        //glow.add(current);
        break;
      }

      if (this.offScreen(current)) {
        break;
      }

      PVector v = PVector.fromAngle(this.angle);
      v.setMag(record);
      strokeWeight(1);
      stroke(255, 0, 200);
      noFill();
      ellipse(current.x, current.y, record * 2, record * 2);
      current.add(v);
    }

    strokeWeight(4);
    stroke(0, 0, 255);
    line(this.pos.x, this.pos.y, current.x, current.y);

    strokeWeight(4);
    stroke(0, 0, 255);
    fill(0, 255, 0);
    ellipse(this.pos.x, this.pos.y, 16, 16);
    ellipse(current.x, current.y, 16, 16);
  }

  boolean offScreen(PVector v) {
    return v.x <= 0 || v.x >= width || v.y <= 0 || v.y >= height;
  }
}
