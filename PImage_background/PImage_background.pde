PImage H;
color c;
int x,y;

void setup(){
  size(500,500);
  H = loadImage("lena.jpg");
  H.resize(200,200);
  c = color(0);
  x=width/2 - H.width/2;
  y=height/2 - H.height/2;
  
  println(x);
  println(y);
}
void draw(){
background(c);
c= H.get(mouseX-x, mouseY-y);
println("R:" + red(c));
image(H,x,y);
}
