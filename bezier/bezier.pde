void setup() {
  size(800, 800);
  background(125);
  noFill();
}

void draw() {
  background(125); // ripulisce ogni frame
  
  textSize(40);
  fill(255);
  text("A1", 185, 50);
  text("C1", mouseX, mouseY);
  text("C2", 15, 300);
  text("A2", 190, 300);
  
  stroke(255, 0, 0);
  
  // linee di riferimento
  line(185, 50, mouseX, mouseY); // da A1 a C1
  line(15, 300, 190, 300);       // da C2 a A2
  
  stroke(0, 255, 0);
  
  // curva di Bézier: dinamica
  bezier(185, 50, mouseX, mouseY, 15, 300, 190, 300);
}
