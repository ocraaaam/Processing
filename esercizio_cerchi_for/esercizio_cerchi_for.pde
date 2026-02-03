int diametro=50;

void setup(){
size(1050,500);  
} // aggiunto dopo

void draw(){

ellipseMode(CORNER);
for(int y=0; y<height; y+=diametro){
 for(int x=0; x<width; x+=diametro){
   if(dist(x,y,mouseX,mouseY)< diametro/2) // distanza fra la posizione e quella del mouse // aggiunto dopo
    fill(0,0,width); // non uso 255 perche con colormode e stato modificato
   else
    fill(x,y,0);
   ellipse(x,y, 50,50);
   
  
 }
}
}
  
