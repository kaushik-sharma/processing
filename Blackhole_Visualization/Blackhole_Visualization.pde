int c = 30;
float G = 3.75;
Blackhole m87;
ArrayList<Photon> photons;
float dt = 0.1;

void setup() {
  size(1200, 600, P3D);
  m87 = new Blackhole(width / 2, height / 2, 3000);
  photons = new ArrayList<Photon>();
  for (float y = 0; y <= height / 2; y += 5) {
    photons.add(new Photon(width - 20, y));
  }
}

void draw() {  
  background(255);
  for (Photon p : photons) {
    m87.pull(p);    
    p.update();
    p.show();
  }
  m87.show();
}