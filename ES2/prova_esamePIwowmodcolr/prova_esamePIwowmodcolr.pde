PImage Im, Iw;

void setup() {
size(512, 256);

Im = loadImage("lena.png");
Im.resize(256,256);

Iw = wow(Im);
}

void keyPressed() {
 if(key == 'r')
 setup();
}

void draw() {
 image(Im, 0,0);
 image(Iw,256,0);
}


PImage wow(PImage Im) {
  PImage R = Im.copy();
  
  int n = (int)random(0,256);
  
  for(int y = 0; y< Im.height; y++) {
    for(int x = 0; x<Im.width/2; x++) {
      color c1 = R.get(x,y);
      color c2 = R.get(x + Im.width/2, y);
      
      R.set(x,y,c2);
      R.set(x+ Im.width/2, y, c1);
    }
  }
  
   for(int j = 0; j< Im.height; j++) {
    for(int i = 0; i< Im.width; i++) {
      int r = (int)(red(R.get(i,j)));
      int g = (int)(green(R.get(i,j)));
      int b = (int)(blue(R.get(i,j)));
      
      if(j < n) {
         R.set(i,j,color(b,g,r));
      }else{
           R.set(i,j,color(r,b,g));
      }
      
    }
   }
  
  
  
return R;
}
