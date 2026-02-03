float y = 0;
float x;
float speed = 2;
float gravity = 0.3;
float attrito = -0.65;

void setup() {
 size(600,600);
 x = width/2;
}

void draw() {
background(255);
fill(255,0,0);
stroke(0,0,255);
ellipse(x,y,50,50);

y = y+speed;
speed = speed+gravity;

if(y>height) {
  speed = speed*attrito;
  y = height; // importante
}
}
