PImage Im, Ih, Ih2;

void setup() {
  size(768,256);
  Im = loadImage("lena.png");
  Im.resize(256,256);
  Im.filter(GRAY);
  
  int h = (int)random(1,256);
  int k = (int)random(1,256);
  int n = (int)random(3,11);
  
  Ih = hash(Im, h ,k);
  
  Ih2 = hash2(Im, h, k, n);
}

void draw() {
  
 image(Im,0,0);
 image(Ih,256,0);
 image(Ih2, 512, 0);
}

void keyPressed() {
  if(key == 'r') 
  setup();
}

PImage hash(PImage Im, int h, int k) {
  // 1. Creo una copia per non modificare l'originale
  PImage R = Im.copy(); 

  // 2. Scorro tutta l'immagine con due cicli (x e y)
  for (int x = 0; x < Im.width; x++) {
    for (int y = 0; y < Im.height; y++) {
      
      // 3. SE la coordinata x è h o k (linee verticali)
      // OPPURE SE la coordinata y è h o k (linee orizzontali)
      if (x == h || y == k) {
        R.set(x, y, color(0)); // Coloro di nero
      }
      
    }
  }

  return R;
}

PImage hash2(PImage Im, int h, int k, int n) {
  PImage bs = Im.copy();
  
  PImage tmp;
  int off=n/2;
  float[] tmpF;  
  tmpF= new float[n*n];
  
  for(int x=0; x<Im.width; x++){
    for(int y=0; y<Im.height; y++){
      tmp=Im.get(x-off,y-off,n,n);
      tmp.loadPixels();      
      
      for(int i=0; i<tmp.pixels.length; i++){
        tmpF[i]=green(tmp.pixels[i]);
      }      
      bs.set(x,y,color(max(tmpF)));
    }
  } 
  
  PImage R = hash(bs, h, k);
  
 return R ;
}
