PImage img;
PImage imgMod;
int KS = 120;

void setup() {
  size(512, 512);
  img = loadImage("image.jpg");
  img.resize(512, 512);
  imgMod = img.copy();
}

void draw() {
  image(imgMod, 0, 0);

  noFill();
  stroke(255, 255, 0);
  rectMode(CENTER);
  rect(mouseX, mouseY, KS, KS);
}

void mousePressed() {
  int x0 = constrain(mouseX - KS/2, 0, width);
  int y0 = constrain(mouseY - KS/2, 0, height);
  int x1 = constrain(mouseX + KS/2, 0, width);
  int y1 = constrain(mouseY + KS/2, 0, height);

  PImage area = imgMod.get(x0, y0, x1-x0, y1-y0);
  area = gray_mean(area);
  imgMod.set(x0, y0, area);
}

void keyPressed() {
  if (key == '+') KS = min(200, KS + 5);
  if (key == '-') KS = max(40, KS - 5);
}

PImage gray_mean(PImage Im) {
  PImage out = Im.copy();
  out.loadPixels();
  for (int i = 0; i < out.pixels.length; i++) {
    color c = out.pixels[i];
    int g = int((red(c) + green(c) + blue(c)) / 3);
    out.pixels[i] = color(g, g, g);
  }
  out.updatePixels();
  return out;
}
