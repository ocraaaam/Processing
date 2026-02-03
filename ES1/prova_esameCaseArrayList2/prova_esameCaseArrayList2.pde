ArrayList<Casa> CaseList;

void setup() {
size(500,500);

CaseList = new ArrayList<Casa>();

}


void draw() {
background(0);  

for(Casa c : CaseList) {
  c.run();
}
  
}


void mousePressed() {
 if(mouseButton == LEFT){
  CaseList.add(new Casa()); 
 }
 if(mouseButton == RIGHT){
  CaseList.add(new Casetta()); 
 }
}


void keyPressed() {
 if(key == 'r') {
  setup(); 
 }
}


class Casa {
float x, y, w, h, vx;
color screenColor;

Casa() {
this.x = random(0,width - 30);
this.y = random(0,height - 30);
this.w = 30;
this.h = w;

this.vx = random(2,10);


screenColor = color(255,255,0);
}

void move() {
x += vx;
if(x + w > width || x < 0) {
  vx = -vx;
}
}

void display() {
noFill();
stroke(screenColor);
rect(x,y,w,h);
triangle(x,y,x+w,y,x + w/2, y-15);
ellipseMode(CORNER);
ellipse(x,y,w,w);
textSize(20);
fill(screenColor);
text("casa",x -5,y + 40);


}

void run() {
 move();
 display();
}
  
  
}


class Casetta extends Casa {
  float angle = 5;
Casetta() {
  super();
  
  screenColor = color(255);
  
}

void move() {
x+= vx;
if(x > width) {
 x = -w;
}
 if(x + w < 0) {
  x = width; 
 }  
  
}

@Override
void display(){
  angle += 5;
  pushMatrix();
  translate(x+ w/2, y + w/2);
  rotate(radians(angle));
  noFill();
  stroke(screenColor);
  rect(-w/2,-h/2,w,h);
  triangle(-w/2,-h/2,-w/2+w,-h/2,-w/2 + w/2, -h/2-15);
  textSize(20);
  fill(screenColor);
  text("casetta",-w/2 -15,-h/2 + 40);
  noFill();
  rect(-w/2 + w/2 - 5, -h/2 + w/2, 10,15);
  popMatrix();
  
  
}
  
  
}
