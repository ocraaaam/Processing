PImage I;
color c;

void setup(){
  I = loadImage("lena.png");
  size(500,500);
  c = color(255,255,0);
  I.loadPixels();
  for(int i= 0; i<I.width; i++){
    I.pixels[pos(i,i,I.width)]=c;
  }
  I.updatePixels();
}

void draw() {
  image(I,0,0);
}

int pos(int x, int y, int w){ // esplicita x,y
  return x+y*w;
}
