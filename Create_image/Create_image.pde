PImage I;
float r,g,b = 0;
color c;


void setup() {
  I = createImage(500,500,RGB);
  size(500,500);
  I.loadPixels();
 
 for (int y= 0; y<I.height; y++){
   for( int x= 0; x<I.width; x++){
    
     r = lerp(0,255,float(x)/I.width); // interpolazione 
     g = lerp(0,255,float(y)/I.height); // interpolazione verde
     c = color(r,g,b);
     I.pixels[pos(x,y,I.width)] = c;
     //I.set(x,y,c);

     
   }
}
I.updatePixels();
}

int pos(int x, int y, int w){
  return x+y*w;
}


void draw()
{
  image(I,0,0);
}
