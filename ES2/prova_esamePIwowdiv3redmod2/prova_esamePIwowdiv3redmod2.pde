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

PImage wow(PImage I){
  PImage R=I.copy();
  PImage terzodx=I.get(2*I.width/3,0, I.width/3, I.height);
  PImage terzosx=I.get(0,0,I.width/3,I.height);
  terzodx.loadPixels();
  terzosx.loadPixels();
  float f=random(0,2);
  float r,g,b;
  for(int i=0;i<terzodx.pixels.length; i++){
    r=red(terzodx.pixels[i]);
    g=green(terzodx.pixels[i]);
    b=blue(terzodx.pixels[i]);
    
    terzodx.pixels[i]=color(r*f,g,b);
  }
  for(int i=0;i<terzosx.pixels.length; i++){
    r=red(terzosx.pixels[i]);
    g=green(terzosx.pixels[i]);
    b=blue(terzosx.pixels[i]);
    
    terzosx.pixels[i]=color(r/f,g,b);
  }
  
  terzodx.updatePixels();
  terzosx.updatePixels();
  
  R.set(0,0,terzodx);
  R.set(2*I.width/3,0,terzosx);
  return R;
}

void keyPressed(){
  if(key=='r'||key=='R')
    setup();
} 
