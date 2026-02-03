int x;

void setup(){
  size(700,700);
    x = width/2 - 25;
}


void draw(){
  background(0);
  rect(x,height/2 - 25, 50,50);
  
}

void keyPressed(){ // restituisce una variabile coded
  if(key==CODED){
    if(keyCode == LEFT){
       println(LEFT);
      x -= 5;
      }
      else if(keyCode == RIGHT){
        println(RIGHT);
      x += 5;
      }
  }
  }
