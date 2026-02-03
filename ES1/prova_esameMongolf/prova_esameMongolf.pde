Mongolfiera m;
MongolfieraMotorizzata mm;

void setup() {
 size(512,512);
 float x,y, y1,w,h, d;
 x = random(0,width - 60);
 y = random(0 + 60,height/3);
 y1 = random(height/3 + 60, height - 60);
 w = 60;
 h = 30;
 d = 70;
 
 m = new Mongolfiera(x,y,w,h,d);
 mm = new MongolfieraMotorizzata(x,y1,w,h,d);
}

void draw() {
background(255);

m.run();
mm.run();
}


void keyPressed() {
 if(key == 'r') {
   setup();
 }
}

class Mongolfiera {
  float x,y,w,h,d,vx;
  color screenColor;
  Mongolfiera(float x, float y,float w, float h,float d){
   this.x = x;
   this.y= y;
   this.w = w;
   this.h = h;
   this.d = d;
   this.vx = random(2,10);
   
    screenColor = color(0,255,0);
  }
  
  void move() {
    x += vx;
    if(x > width) {
      x = -w;
    }
    if(x + w < 0){
     x = width; 
    }
  }
  
  void display() {
  fill(screenColor);
  ellipseMode(CORNER);
  line(x,y,x-5,y-d +10 +10);
  line(x + w,y,x + w +5,y - d + 10 +10);
  ellipse(x - 5,y- d - 10,d,d);
  rect(x,y,w,h);
  }
  
  void run() {
   display();
   move();
  }
}

class MongolfieraMotorizzata extends Mongolfiera{
 MongolfieraMotorizzata(float x, float y,float w, float h,float d){
  super(x,y,w,h,d); 
   
  float g = random(0, 255);
  screenColor = color(g);

   this.vx = vx/2;
 }
 
 @Override
 void move(){
  x += vx;
  if(x + w > width || x < 0) {
   vx = -vx; 
  }
 }
  
  
}
