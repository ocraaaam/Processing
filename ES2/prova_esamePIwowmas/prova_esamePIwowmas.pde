PImage Im, Iw, Ix;

void setup() {
  size(768,256);
  
  Im = loadImage("lena.png");
  
  Im.resize(256,256);
  Im.filter(GRAY);
  
  int n = int(random(5,15));
  Iw = wow(Im);
  Ix = wow(mas(Im, n));
  
}


void draw() {
  background(0);
  
  image(Im,0,0);
  image(Iw,256,0);
  image(Ix,256+256,0);
  
}

void keyPressed(){
  if( key == 'r') {
    setup();
  }
}

PImage wow(PImage I) {
  PImage R = I.copy();
  
   for (int y = 0; y < I.height/2; y++) {
    for (int x = 0; x < I.width; x++) {

      color c1 = I.get(x, y);
      color c2 = I.get(x, y + I.height/2);

      R.set(x, y, c2);
      R.set(x , y + I.height/2, c1);
    }
  }
  
  // AGGIUNTA FONDAMENTALE: Diagonale bianca dal centro in basso a destra
  int centerX = I.width / 2;
  int centerY = I.height / 2;
  
  // Scorriamo fino alla fine dell'immagine
  for (int i = 0; centerX + i < I.width && centerY + i < I.height; i++) {
    R.set(centerX + i, centerY + i, color(255)); // Pixel bianco
  }
  
 return R; 
}

PImage mas(PImage I, int N) {
  PImage R = I.copy();
  PImage tmp;
  int off=N/2;
  float[] tmpF;  
  tmpF= new float[N*N];
  
  for(int x=0; x<I.width; x++){
    for(int y=0; y<I.height; y++){
      tmp=I.get(x-off,y-off,N,N);
      tmp.loadPixels();      
      
      for(int i=0; i<tmp.pixels.length; i++){
        tmpF[i]=green(tmp.pixels[i]);
      }      
      R.set(x,y,color(max(tmpF)));
    }
  } 
  return R;

}
