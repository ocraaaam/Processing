PImage Im, Iw;

void setup() {
  size(512, 512);

  Im = loadImage("lena.png");
  Im.resize(512, 512);

  Iw = wow(Im);
}

void draw() {
  image(Iw, 0, 0);
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    setup();
  }
}

PImage wow(PImage I) {

  PImage R = I.copy();
  float f = random(0, 2);

  int terzo = I.width / 3;

  // -----------------------------
  // 1) scambio terzo sinistro <-> terzo destro
  for (int y = 0; y < I.height; y++) {
    for (int x = 0; x < terzo; x++) {

      color c1 = I.get(x, y);
      color c2 = I.get(x + 2*terzo, y);

      R.set(x, y, c2);
      R.set(x + 2*terzo, y, c1);
    }
  }

  // -----------------------------
  // 2) modifica del rosso
  for (int y = 0; y < I.height; y++) {
    for (int x = 0; x < I.width; x++) {

      color c = R.get(x, y);

      float r = red(c);
      float g = green(c);
      float b = blue(c);

      // terzo sinistro: rosso / f
      if (x < terzo) {
        R.set(x, y, color(r / f, g, b));
      }
      // terzo destro: rosso * f
      else if (x >= 2*terzo) {
        R.set(x, y, color(r * f, g, b));
      }
      // terzo centrale: invariato
    }
  }

  return R;
}
