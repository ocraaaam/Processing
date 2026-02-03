ArrayList<Block> MoniList;

void setup() {
size(512,512); 
MoniList = new ArrayList<Block>();  

}

  void draw() {
  background(0);
  for(Block m : MoniList) {
    m.run();
  }
  
}


void keyPressed() {
if(key == 'a') {
  MoniList.add(new Block());
}
if(key == 's') {
  MoniList.add(new ABlock());
}
if(key == 'r') {
  setup();
}
  
}


class Block {
 
float x,y,w,h,vx;
color screenColor;

Block(){
 this.x = random(0, width- 40);
 this.y = random(0,height /2 + 20);;
 this.w = 40;
 this.h = 40;
 this.vx = 5;
 
 screenColor = color(255,0,0);
  
}

void move() {
 x += vx;
 
 if(x + w > width || x < 0) {
   vx = -vx;
 }
  
/* if ( x > width) {
   x = -w;
 }else if( x + w< 0 ){
   x = width;
 }*/
}
 

void display() {
  fill(screenColor);
  rect(x,y,w,h);
}


void run(){
  move();
  display();
}
  
}

class ABlock extends Block {
  float angle;
  ABlock(){
  super();
 super.y = random(height/2 - 40 ,height + 40);
  screenColor = color(random(0,150),random(0,255),random(0,255));
  
  }
  
  void display() {
  angle += 5;
  pushMatrix();
  translate(x + w/2, y +h/2);
  rotate(radians(angle));
  fill(screenColor);
//  rectMode(CENTER);
  rect(-w/2,-h/2 ,w,h);

  noStroke();
  //ellipseMode(CENTER);
  ellipse(-w/2 + 20,-h/2 ,w,w);
  popMatrix();
  }
  
  void move() {
    x += vx;
  if ( x > width) {
   x = -w;
  }else if( x + w< 0 ){
   x = width;
  }
  
  }
}
