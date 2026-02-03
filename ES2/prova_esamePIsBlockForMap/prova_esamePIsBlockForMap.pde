PImage Im, IB, IB2;

void setup() {
 size(768,256);
 Im = loadImage("lena.png");
 Im.resize(256,256);
 int h = (int)random(10,80);
 float s = random(0.5,1.5);
 IB = sBlock(Im, h);
 IB2 = sBlock2(Im,h,s);
}

void draw() {
 image(Im,0,0);
 image(IB,256,0);
 image(IB2,256+256,0);
}

void keyPressed() {
  if(key =='r')
  setup();
}


PImage sBlock(PImage Im, int h) {
  PImage R = Im.copy();
  
  for (int i = 0; i < 2; i++){
  
    
    int cx = int(random(R.width));
    int cy = int(random(R.height));
    
    // Calcoliamo i bordi del quadrato basandoci sul centro
    // Start e End per X e Y
    int startX = cx - h/2;
    int endX   = cx + h/2;
    int startY = cy - h/2;
    int endY   = cy + h/2;
    
    
    for ( int y = cy - h/2; y < cy + h/2; y++) {
      for( int x = cx - h/2; x < cx + h/2; x++) {
        R.set(x,y,color(0,255,255));
        
      }
    }
  }
 return R; 
}

PImage sBlock2(PImage Im, int h, float s) {
    PImage Ib = sBlock(Im, h);
    PImage R = Im.copy();
  
  
  
   R.loadPixels();
  for(int i=0; i<R.pixels.length; i++){
    R.pixels[i]=color(0);
  }  
  float x,y;
  float v1,w1;
  
  for(int v=0; v<Im.width; v++){
    for(int w=0; w<Im.height; w++){
        v1=v-Im.width/2;
        w1=w-Im.height/2;
        
        x=v1*s;
        y=w1*s;
        
        x=x+Im.width/2;
        y=y+Im.height/2;        
        R.set(round(x),round(y),Ib.get(v,w));
    }
  }
  
  R.updatePixels();
  
  
  return R;
}
