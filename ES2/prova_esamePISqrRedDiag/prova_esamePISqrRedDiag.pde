PImage Im, Is, Ic;

void setup() {
size(768,256);

Im = loadImage("lena.png");
Im.resize(256,256);



Is = sqr(Im);
Ic = colo(Is);
  
}


void draw() {
  
image(Im,0,0);
image(Is,256,0);
image(Ic,512,0);
  
}

PImage sqr(PImage Im){
  PImage R = Im.copy();
  
  for(int i = 0; i < height/2; i++){
   for(int j = height/2; j < width; j ++){
     R.set(i,j,color(255,255,0));
   }
  }
  return R;
  
}


PImage colo(PImage Im) {
  PImage base = Im.copy();
  PImage R = sqr(base);
  
  for(int x = 0; x < width; x++) {
    for (int y = 0; y < height; y++) {
    int b = (int)blue(R.get(x,y));
    int r = (int)red(R.get(x,y));
    int g = (int)green(R.get(x,y));
  
  if(x > y) {
    R.set(x,y,color(255,g,b));
  } else {
    R.set(x,y,color(r,g,255));
  }
  
   }
  }
  return R;
}
