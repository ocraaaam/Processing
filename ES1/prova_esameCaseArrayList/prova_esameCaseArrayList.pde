//Casa c;
//Casetta ce;
ArrayList<Casa> caseList;

void setup(){
  size(500,500);
  
  caseList = new ArrayList<Casa>();
  /*float v;
  v = random(2,10);
  c = new Casa(30,30,6,v);
ce = new Casetta(30,30,6,-v);*/
  
}

void draw(){
  background(0);
  
  for (int i = 0; i< caseList.size(); i++) {
    Casa c = caseList.get(i);
    c.run();
  }
  //c.run();
 // ce.run();
}

void mousePressed() {
 if(mouseButton == LEFT) {
   caseList.add(new Casa());
} 
else if (mouseButton == RIGHT) {
  caseList.add(new Casetta());
  }
}
  

void keyPressed() {
  if( key == 'r' || key == 'R' ) {
    setup();
  }
}


class Casa {
  
  float x, y;
  float w, h;
  float vx;
  
  color screenColor;
 
  
  Casa() {
    this.x = random(0, width - 30);
    this.y = random(0, height - 30);
    this.w = 30;
    this.vx = random(2,10);
    
    this.screenColor = color(255,255,0);
  }
  
  
  void move() {
    x += vx;
    
    if(x + w > width || x < 0) { //NO effetto pacman, RIMBALZO
    vx = -vx;
    }
  }
  
  void display() {
    noFill();
    stroke(screenColor);
    strokeWeight(3);
  
    rect(x,y,w,w);
    triangle(x,y, x+ w, y, x + w/2, y -15);
  }
  
  void run(){
    move();
    display();
  }
}

class Casetta extends Casa {
  Casetta() {
    super();
    
    screenColor = color(255);
  }
    
    @Override
    void move() {
      x -= vx;
      
      if (x > width + w){
        x = 0;
      }                      //PACMAN
        if( x < 0) {
          x = width + x;
        }
    }
    
    @Override
    void display() {
      
     super.display();
      
    noFill();
    stroke(screenColor);
    strokeWeight(3);
    float portah = 10;
    float portaw = 10;
    rect(x + (w- portaw)/2, y + w - portaw, portaw, portah);
    
   
  }
  
}
    
    
  
