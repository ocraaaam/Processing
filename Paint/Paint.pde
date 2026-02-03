int w = 10;

void setup(){
  size(800,800);
  stroke(255,0,0);
  strokeWeight(w);
  background(255);
 
}

void draw(){
if(mousePressed){
  line(pmouseX,pmouseY,mouseX,mouseY);
  }
  
}

void keyPressed(){
  if((key == 'g') || (key == 'G')){
    stroke(0,255,0);
  }
   if((key == 'r') || (key == 'R')){
    stroke(255,0,0);
  }
   if((key == 'b') || (key == 'B')){
    stroke(0,0,255);
  }
   if((key == 'u') || (key == 'U')){
    stroke(random(255),random(255),random(255));
  }
  if((key == 'w') || (key == 'W')){
    strokeWeight(w*3);
    stroke(255);
  }else{
    strokeWeight(w);
  }
}
    
