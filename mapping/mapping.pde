float r = 100;

void setup() {
size(700,700);
background(100);

}

void draw() {
 background(0);
 
 r = map(mouseX, 0, width, 20, 250);
 println(r);
 
 fill(255,0,0);
 ellipse(width/2, height/2, r,r);
 
}
