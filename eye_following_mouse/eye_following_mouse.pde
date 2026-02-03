int raggio = 50;
float lato = raggio*sqrt(2);
float move = lato/2;

void setup() {
size(500,500);
ellipseMode(RADIUS);
}

void draw(){
  background(100);
  fill(255);
  ellipse(width/2, height/2, raggio, raggio);
  float x = map(mouseX, 0, width, -move, move);
  float y = map(mouseY, 0, height, -move, move);

  fill(0);
  ellipse(width/2+x, height/2+y,15,15);

}
