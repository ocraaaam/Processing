int diametro = 50;

void setup(){
  size(700,700);
  background(255);
  colorMode(RGB,width);
  frameRate(30);
}

void draw(){
  
for(int y=diametro/2; y<height; y+=diametro){
 for(int x=diametro/2; x<width; x+=diametro){
   
   if(dist(x,y,mouseX,mouseY)< diametro/2) // distanza fra la posizione e quella del mouse
    fill(0,0,width); // non uso 255 perche con colormode e stato modificato
   else
    fill(x,y,0);
   ellipse(x,y, diametro,diametro);
  
 }
}
}
