Ball b; 
HyperBall hb;

void setup() {
size(512,256);

float x, y, x1, y1;
x = random(0, width/2);
y = random(0 + 40, height - 40);
x1 = random(width/2, width);
y1 = random(0 + 40,height - 40);


b = new Ball(x,y,40);
hb = new HyperBall(x1,y1,40);
  
}


void draw() {
  background(0);
 b.run();
hb.run();
  
}


void keyPressed() {
 if(key == 'r')
 setup();
}



class Ball {
  
 float x;
 float y;
 float r;
 float vx;
 
 color screenColor;
 
 Ball(float x, float y, float r) {
 this.x = x;
 this.y = y;
 this.r = r;
 this.vx = 5;
 
 screenColor = color(255,0,0);
 }
 
 void move(){
  y += vx;
  
  if(y + r/2 > height || y - r/2< 0){
    vx = -vx;
  }
 }
 
 
 void display() {
  noStroke(); 
  fill(screenColor);
  ellipse(x,y,r,r);
 }
 
 
 void run() {
  display();
  move();
 }
  
}



class HyperBall extends Ball {
  HyperBall(float x, float y, float r){
  super(x,y,r);
  
  screenColor = color(0,0, 255);
}

boolean mouseInside() {
  if (mouseX > x -r && mouseX < x+r && mouseY > y && mouseY < y + r){
    return true;
  } else {
      return false;
    }
}

@Override
void display() {
  super.display();
   noStroke(); 
  
  if(mouseInside() == true){
    screenColor = color(random(0,255),random(0,255), random(0,255));
  }
  fill(screenColor);
  ellipse(x,y,r,r);
}
}
