Block b;
AmazingBlock ab;

void setup() {
  size(256,512);
  
  float ax= random(0, width - 40);
  float ay= random(0, height - 256 -60);
  float abx= random(0, width - 40);
  float aby = random(128 +60 , height -60);
  

  
  b = new Block(ax,ay, 40,60 );
  
  ab = new AmazingBlock(abx, aby, 40,60 );
  
}

void draw() {
  background(255);
  
  b.run();
  ab.run();
  
}

void keyPressed() {
  if(key == 'r') {
    setup();
  }
}

class Block {
  
  float x,y,w,h;
  float vx;
  
  color screenColor;
  
  Block(float x, float y, float w, float h) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
    this.vx = 4;
    
    screenColor = color(0,255,0);
    
  }
   
void move() {
  x += vx;
  
  if(x + w - 30 > width || x + 30< 0) {
    vx = -vx;
  }
}

void display() {
 noStroke();
 fill(screenColor);
 rect(x,y,w,h);
}

void run(){
  display();
   move();
}

}

class AmazingBlock extends Block {
  float angle;
  
  AmazingBlock(float x, float y, float w, float h) {
    super(x,y,w,h);
    
    this.angle = random(0, 360);
    
  }
  @Override
  void move(){
    
  angle += 5;
  screenColor = color(angle%256, 255-angle%256, 255);

  x += vx;
  
  if(x + w - 30 > width || x + 30< 0) {
    vx = -vx;
    }
   }
   
   void display(){
   pushMatrix();
     
   translate(x+ w/2, y + h /2);
   rotate(radians(angle));
  
   noStroke();
   fill(screenColor);
   rect(-w/2,-h/2,w,h);
   
   popMatrix();
   
   
   }

 }
   
  
  
  


  
  
