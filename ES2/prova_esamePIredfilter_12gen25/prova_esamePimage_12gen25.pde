PImage Im, Is, Ic;

PImage sqr(PImage I) {
  PImage R = I.copy();
  
  for(int j = I.height/2; j<I.height; j++){
    for(int i=0; i<I.width/2; i++){
      R.set(i,j,color(255,255,0));
    }
  }
  return R;
}

PImage colo(PImage I){
  PImage R = I.copy();
  for(int x = 0; x<I.width; x++){
    for(int y =0; y<I.height; y++){
      int r = (int)(red(R.get(x,y)));
      int g = (int)(green(R.get(x,y)));
     
      if(x>y){
        
        R.set(x,y,color(r,0,0));
      }else{
        R.set(x,y,color(0,g,0));
      }
    }
  }
  
  for(int j = I.height/2; j<I.height; j++){
    for(int i=0; i<I.width/2; i++){
      R.set(i,j,color(255));
    }
  }
  return R;
}

void setup() {
Im=loadImage("lena.png");
Im.resize(256,256);
size(768,256);
image(Im,0,0);
Is=sqr(Im);
image(Is,256,0);
Ic=colo(Im);
image(Ic,512,0);
}
