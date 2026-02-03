void setup() {
  size(700,700);
}

void draw() {
  float x = map(mouseX, 0, width, 250,450);
  float y = map(mouseY, 0, height, 250,450);
  ellipse(x,y,40,40);

}
