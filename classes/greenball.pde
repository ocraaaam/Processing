class greenBall extends Ball {

  greenBall(float x, float y, float s, float sx, float sy) {
    super(x, y, s, sx, sy);
  }

  greenBall(float x, float y, float s) {
    super(x, y, s);
  }

  //@Override
  void display() {
    fill(0, 255, 0);
    strokeWeight(5);
    stroke(255, 0, 255);
    ellipse(posX, posY, size, size);
  }
  
  void gravity() {
    sy += 0.8;
}
}
