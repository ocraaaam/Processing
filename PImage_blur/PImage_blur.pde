PImage I;
int g = 0;

void setup(){
  I = loadImage("lena.jpg");
  size(512, 512);
}

void draw(){
  image(I, 0, 0);
}

void keyTyped(){
  if (key == '+')
  {
    g++;
    I.filter(BLUR, g);
  }
  
  if (key == 'r' || key == 'R')
  {
    I = loadImage("lena.png");
    g = 0;
  }
  
  //non ha senso implementare un g--
  //poiché applica un blur all'immagine già blurata
}
