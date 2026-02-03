PImage Im, Ir;

void setup() {
 size(512,256);
 
 Im = loadImage("lena.png");
 Im.resize(256,256);
 
 
 Ir = rev(Im);
}


void draw() {
 image(Im,0,0);
 image(Ir,256,0);
}


void keyPressed() {
 if(key == 'r') {
  setup(); 
 }
}


PImage rev(PImage Im) {
  PImage R = Im.copy();
  
  for(int x = 0; x < Im.width/2; x++) {
   for(int y = 0; y < Im.height; y++) {
    color c1=  Im.get(x,y);
    color c2 = Im.get(x+Im.width/2,y);
     
     
     R.set(x ,y,c2);
     R.set(x + Im.width/2,y,c1);
     
     
   }
  }
  
  for(int i = 0; i < Im.width/2; i++) {
   for(int j = 0; j < Im.height; j++) {
  
    if(i == j){
    R.set(i,j,color(random(0,255), random(0,255),random(0,255)));
    }
   }
  }

  
  
 return R; 
}
