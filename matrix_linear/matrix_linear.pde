PImage I;
float r,g,b;
color c,c1;
int ar;

//matrice LINEARIZZATA

void setup(){
  I=loadImage("lena.jpg");
  size(204,192);
  ar=0;
}

void draw(){
  image(I,0,0);
}

void keyPressed(){
  if(key == '-')
  ar--;
  
  if(key== '+')
  ar++;
  
  I.loadPixels();
  for(int i=0; i<I.pixels.length; i++){
    c1=I.pixels[i];
    c = color(red(c1) +ar, green(c1), blue(c1));
    I.pixels[i] = c;
  }
  I.updatePixels();
}
