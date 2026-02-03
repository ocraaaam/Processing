
Cerchio c;
GrandeCerchio gc;

void setup() {
 size(512,700);
 
 float x,x1,y1,y,w,h;
 x =random(0, width/2);
 x1 = random(width/2, width);
 y = random(0, height - 30);
 y1 = random(0, height - 30);
 w = 30;
 h= 30;
 
 c = new Cerchio(x,y,w,h);
 gc = new GrandeCerchio(x1,y1,w,h);
  
}


void draw() {
background(0);
c.run();
gc.run();
  
}



void keyPressed() {
 if(key == 'r'){
   setup();
  
}
}



class Cerchio {
  
  float x,y,w,h,vx, g,lerpy;
  color screenColor;
  
  Cerchio(float x, float y, float w, float h){
    this.x= x;
    this.y =y;
   
    this.lerpy =y;
    this.w = w;
    this.h =h;
    this.vx = 0;
    this.g = 0.1;
    screenColor = color(255,0,0);
    
  }
  
  void move(){
    y += vx;
    
    if(y + h/2> height) {
     vx = int(vx*-0.65); 
     y = height - 15;
    }else{
      vx = vx+g;
    }
  }
  
  void display() {
    
 
   //   lerpy = lerp(lerpy, y, 0.1);
      
    
   fill(screenColor);
   ellipse(x,y,w,h);
   
  }
  
  void run() {
    display();
    move();
  }
}


class GrandeCerchio extends Cerchio {
  GrandeCerchio(float x, float y, float w, float h){
    super(x,y,w,h);
    
    screenColor = color(0,255,0);
  }
  
  
  
}
