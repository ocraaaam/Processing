PImage miaFoto;

void setup(){
  size(600,600);
  miaFoto = loadImage("foto.png");
  println("Larghezza: " + miaFoto.width);
  println("Altezza: " + miaFoto.height);
}

void draw(){
  background(0);
  image(miaFoto,40,40);
}

void mousePressed() {
  miaFoto.resize(miaFoto.width/2, miaFoto.height/2);
}

void keyTyped() {
  if(key == 's' || key == 'S'){
    miaFoto.save("data/impiccola.jpg");
    println("Immagine salvata");
  }

  if(key == 'c' || key == 'C'){
    save("output/canvas.jpg");
    println("Canvas salvata");
  }
}
