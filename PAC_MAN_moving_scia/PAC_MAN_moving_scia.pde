//pacman
int dir = 1;
int v = 4;
int r = 40;
int x = r;
int a = 30;
int dir_a = 1;
int va = v/2;

// Variabili per l'effetto scia
float lerpX = r;

void setup(){
  size(800,800);
  ellipseMode(RADIUS);
}

void draw(){
  // Sfondo semi-trasparente per effetto scia
  fill(0, 30); // Nero con trasparenza
  rect(0, 0, width, height);
  
  fill(255,255,0);
  
  // Applica lerp per creare la scia
  lerpX = lerp(lerpX, x, 0.1);
  
  // Disegna Pacman nella posizione "lerpata" (con ritardo)
  if(dir==1)
    arc(lerpX, height/2, r, r, radians(a), radians(360-a));
  else  
    arc(lerpX, height/2, r, r, radians(180+a), radians(360+180-a));
  
  fill(0);
  ellipse(lerpX, height/2-20, 3, 3);

  // I controlli originali rimangono sulla posizione reale (x)
  if(x>=width-r || x<r){
    dir = -dir;
  }
  
  if(a>30 || a<0){
    dir_a = -dir_a;
  }
  
  // Aggiorna la posizione reale
  x += dir*v;
  a += dir_a*va;
}
