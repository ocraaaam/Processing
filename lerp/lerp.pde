void setup(){
  size(800,800);
  strokeWeight(5);
  int x1 = 10;
  int y1 = 10;
  int x2 = 300;
  int y2 = 300;
  line(x1, y1, x2, y2);

for(int i = 1; i <10; i++){
  
  stroke(255,0,0);
  float perc = i/10.0;
  float x = lerp(x1, x2, perc); // lerp no labpre sull asse cartesiano
  float y = lerp(y1,y2,perc);
  point(x,x);
  } 
}
    
