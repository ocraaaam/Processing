int l= 50;

void setup(){
  size(500,500);
  background(0,255,0);
  
  for(int y=0; y<height; y+=l){
    for(int x=0; x<width; x+=l){
      fill(random(255),130); //sto passando valore randomico di grigio + una trasparenza al 50%
      rect(x+random(-5,5), y+random(-5,5), l,l);
      
    }
  }
}

void draw(){
  
}

void mousePressed(){ // or keyPressed
  println("Hai Premuto Il Mouse");
  setup();
}
