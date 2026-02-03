class Auto {
  float x, y;
  float vel;
  float lunghezza;
  float altezza;

  Auto() {
    lunghezza = random(60, 200);
    altezza = lunghezza / 2;
    x = 0;
    y = height / 3;
    vel = random(2, 4);
  }

  void update() {
    x += vel;
    if (x > width) {
      x = -lunghezza;
    }
  }

  void display() {
    // corpo
    fill(255, 0, 0);
    rect(x, y, lunghezza, altezza);

    // ruote
    fill(0);
    ellipse(x + lunghezza/3, y + altezza, altezza/2, altezza/2);
    ellipse(x + 2*lunghezza/3, y + altezza, altezza/2, altezza/2);
  }
}
class AutoElettrica extends Auto {
  boolean mostraTriangolo = true;

  AutoElettrica() {
    super();
    y = 2 * height / 3;
    vel *= 2;
  }

  @Override
  void update() {
    x += vel;
    if (x > width) {
      x = -lunghezza;
      mostraTriangolo = false;
    }
  }

  @Override
  void display() {
    // colore verde random
    fill(0, random(100,255), 0);
    rect(x, y, lunghezza, altezza);

    // ruote nere
    fill(0);
    ellipse(x + lunghezza/3, y + altezza, altezza/2, altezza/2);
    ellipse(x + 2*lunghezza/3, y + altezza, altezza/2, altezza/2);

    // triangolo giallo
    if (mostraTriangolo) {
      fill(255, 255, 0);
      float cx = x + lunghezza/2;
      float cy = y - 30;
      triangle(cx - 15, cy + 15, cx + 15, cy + 15, cx, cy - 15);
    }
  }
}
Auto a;
AutoElettrica ae;

void setup() {
  size(512, 512);
  background(255);
  a = new Auto();
  ae = new AutoElettrica();
}

void draw() {
  background(255);
  a.update();
  a.display();
  ae.update();
  ae.display();
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    setup();
  }
}
