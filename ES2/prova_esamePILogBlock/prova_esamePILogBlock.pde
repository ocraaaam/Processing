PImage Im, Il, Il2;

void setup() {
size(768,256);
Im = loadImage("lena.png");

Im.resize(256,256);
Im.filter(GRAY);
Il = logOp(Im);

int k = (int)random(10,70);
int h = (int)random(10,70);

Il2 = logOp2(Im, h, k);
  
}


void draw() {

image(Im,0,0);
image(Il,256,0);
image(Il2,256+256,0);
  
}

void keyPressed() {
  if(key == 'r')
  setup();
  
}

PImage logOp(PImage Im) {
   PImage R=Im.copy();  
  R.loadPixels();
  Im.loadPixels();  
  float r,g,b;
  float C=255/log(256);  
  for(int i=0; i<R.pixels.length; i++){
    r=C*log(1+red(Im.pixels[i]));
    g=C*log(1+green(Im.pixels[i]));
    b=C*log(1+blue(Im.pixels[i]));    
    R.pixels[i]=color(r,g,b);
  }  
  R.updatePixels();   
  return R;
}


PImage logOp2(PImage Im, int h, int k) {
  PImage Ib = Im.copy();
  
  int cx;
  int cy;
  
  cx = (int)random(0, Im.width);
  cy = (int)random(0, Im.height);
  
  int startX = cx - k/2;
  int endX = cx + k/2;
  int startY = cy - h/2;
  int endY = cy + h/2;
  
  for(int y = startY; y < endY; y++) {
    for (int x = startX; x< endX; x++) {
      Ib.set(x,y,color(0));
    }
  }
  
  
  PImage R = logOp(Ib);
  
  return R;
}
