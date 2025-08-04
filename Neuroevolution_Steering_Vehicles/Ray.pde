class Ray {
  PVector pos, dir;
  float angle;

  Ray(PVector pos, float angle) {
    this.pos = pos;
    this.angle = angle;
    this.dir = PVector.fromAngle(angle);
  }

  void rotate(float offset) {
    this.dir = PVector.fromAngle(this.angle + offset);
  }

  PVector cast(Boundary bound) {
    float x1 = bound.a.x;
    float y1 = bound.a.y;
    float x2 = bound.b.x;
    float y2 = bound.b.y;

    float x3 = this.pos.x;
    float y3 = this.pos.y;
    float x4 = this.pos.x + this.dir.x;
    float y4 = this.pos.y + this.dir.y;

    float den = (x1 - x2) * (y3 - y4) - (y1 - y2) * (x3 - x4);
    if (den == 0) {
      return null;
    } else {
      float t = ((x1 - x3) * (y3 - y4) - (y1 - y3) * (x3 - x4)) / den;
      float u = -((x1 - x2) * (y1 - y3) - (y1 - y2) * (x1 - x3)) / den;
      if (t >= 0 && t <= 1 && u >= 0) {
        PVector pt = new PVector();
        pt.x = x1 +  t * (x2 - x1);
        pt.y = y1 +  t * (y2 - y1);
        return pt;
      } else {
        return null;
      }
    }
  }
}