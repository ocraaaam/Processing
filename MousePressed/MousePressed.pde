void setup(){
  size(500,500);
}

void draw() {
 if(mousePressed){ // variabile boolenaa mi da true o fLSE
   if(mouseButton==LEFT){ // MOUSE BUTTON MI DA LEFT CENTER O RIGHT IN BASE AI BOTTONI DEI MOUSE
   println("LEFT");
  }
  if(mouseButton==RIGHT){ // MOUSE BUTTON MI DA LEFT CENTER O RIGHT IN BASE AI BOTTONI DEI MOUSE
   println("RIGHT");
   
  }
  if(mouseButton==CENTER){ // MOUSE BUTTON MI DA LEFT CENTER O RIGHT IN BASE AI BOTTONI DEI MOUSE
   println("CENTER");
   
  }
 }
  
  if(keyPressed){
    
    if(key == 'a'){ // è case sensitive
      println("hai premuto a");
   }
  }
}
