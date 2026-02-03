size(1050,500);
int larghezza_freccia=150;
strokeWeight(25);
for(int x=0; x<width; x+=50){
  if(x+larghezza_freccia<=width){
  stroke(x%256, x%256, x%256);
  line(x,0,x+larghezza_freccia, height/2);
  line(x,height, x+larghezza_freccia,height/2);
  }
}
