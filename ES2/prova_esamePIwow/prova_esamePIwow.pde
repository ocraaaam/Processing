PImage Im,Iw;
int perc;

void setup() {
  size(512,256);
  
  Im= loadImage("lena.png");
  Im.resize(256,256);
  
  perc = int(random(0,100));
  
Iw = wow(Im);
}

void draw() {
  background(0);
  
  image(Im,0,0);
  image(Iw,256,0);
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    setup();
  }
}

PImage wow(PImage I) {

  PImage R = I.copy();
 

  // -----------------------------
  // 1) scambio metà sinistra / destra
  for (int y = 0; y < I.height; y++) {
    for (int x = 0; x < I.width/2; x++) {

      color c1 = I.get(x, y);
      color c2 = I.get(x + I.width/2, y);

      R.set(x, y, c2);
      R.set(x + I.width/2, y, c1);
    }
  }

  // -----------------------------
  // 2) parte superiore / inferiore
  int limite = int(I.height * perc / 100.0);

  for (int y = 0; y < I.height; y++) {
    for (int x = 0; x < I.width; x++) {

      color c = R.get(x, y);

      int r = int(red(c));
      int g = int(green(c));
      int b = int(blue(c));

      if (y < limite) {
        // sopra: scambio rosso e blu
        R.set(x, y, color(b, g, r));
      } 
      else {
        // sotto: scambio verde e blu
        R.set(x, y, color(r, b, g));
      }
    }
  }

  return R;
}
