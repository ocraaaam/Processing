ArrayList<Cifra> cifreList;

void setup() {
  size(500,500);
  
  cifreList = new ArrayList<Cifra>();
  
}

void draw() {
  background(0);
  
  for (Cifra c : cifreList) {
    c.run();
  }
}

void keyPressed() {
  if(key >= '0' && key <= '4'){
    cifreList.add(new Cifra());
  }
   if(key >= '5' && key <= '9'){
     cifreList.add(new Cifrona());
   }
   if (key == 'r' || key == 'R') {
     setup();
   }
}

class Cifra {
  float x, y;
  float vy;
  char num;
  color screenColor;
  
  Cifra() {
    this.x = random(0 + 32, width-32);
    this.y = random(0+ 32, width-32);
    this.vy = random(2,10);
    this.screenColor = color(0,255,255);
    this.num = key;
  }
  
  void move() {
    y += vy;
    
    if(y > height){
      y = 0;
    }
    if(y < 0){
      y = height;
    }
  }
    
    void display() {
      textSize(32);
      fill(screenColor);
      text(num,x,y);
      
    }
    
    void run() {
     move();
     display();
    }
  }
  
  class Cifrona extends Cifra {
    
    Cifrona() {
    super();
    
    screenColor = color(255);
    
    
  }

  void move(){
     y -= vy;
    
    if(y > height){
      y = 0;
    }
    if(y < 0){
      y = height;
    }
  }
  
  void display() {
      textSize(32);
      fill(screenColor);
      text(num,x,y);
      
      noFill();
      
      ellipse(x +7,y -8,35,35);
      stroke(screenColor);
      
    }
    

  }
