ArrayList<Ball> ab;

void setup(){
 size(800,500);
 ab = new ArrayList<Ball>();
  
}

void draw(){
// background(0);
noStroke();
 fill(0,40);
 rect(0,0,width, height);
 for (Ball b:ab){
  b.run(); 
 }
}

void keyPressed() {
  if (key == 'n' || key == 'N') {
    ab.add(new Ball(
      random(35, width-35), 
      random(35, height-35), 
      random(30, 70),
      random(1,10),
      random(1,10)
    ));
  }

  if (key == 'g' || key == 'G') {
    ab.add(new greenBall(
      random(35, width-35), 
      random(35, height-35), 
      random(30, 70),
      random(1,10),
      random(1,10)
    ));
  }

  // Ecco il switch corretto
  switch(key) {
    case 'p': // pausa
      noLoop();
      break;
    case 'r': // riprendi
      loop();
      break;
  }
}
