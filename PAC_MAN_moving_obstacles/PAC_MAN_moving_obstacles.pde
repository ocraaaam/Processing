//pacman
int dir = 1;
int v = 8;
int r = 40;
int x = r;
int a = 30;
int dir_a = 1;
int va = v/2;

// Variabili per un solo rettangolo ostacolo
float ostacoloX, ostacoloY, ostacoloW, ostacoloH;

void setup(){
  size(800,800);
  ellipseMode(RADIUS);
  frameRate(60);
  generaOstacolo(); // Genera il primo ostacolo
}

void draw(){
  background(0);
  
  // Disegna l'ostacolo
  fill(255,0,0); // Rosso
  rect(ostacoloX, ostacoloY, ostacoloW, ostacoloH);
  
  // Disegna Pacman
  fill(255,255,0);
  if(dir==1)
    arc(x, height/2, r, r, radians(a), radians(360-a));
  else  
    arc(x, height/2, r, r, radians(180+a), radians(360+180-a));
  
  fill(0);
  ellipse(x, height/2-20, 3, 3);

  // Controlla collisione con i bordi
  if(x>=width-r || x<r){
    dir = -dir;
    generaOstacolo(); // Genera nuovo ostacolo quando tocca il bordo
  }
  
  // Controlla collisione con ostacolo
  if(x + r > ostacoloX && x - r < ostacoloX + ostacoloW && 
   height/2 + r > ostacoloY && height/2 - r < ostacoloY + ostacoloH){
    dir = -dir; // Torna indietro se tocca l'ostacolo
  }
  
  // Controlla animazione bocca
  if(a>30 || a<0){
    dir_a = -dir_a;
  }
  
  x+=dir*v;
  a+=dir_a*va;
}

// Funzione per generare un ostacolo casuale
void generaOstacolo(){
  ostacoloX = random(200, width-200);  // X casuale
  ostacoloY = random(200, height-200); // Y casuale  
  ostacoloW = random(50, 150);         // Larghezza casuale
  ostacoloH = random(50, 150);         // Altezza casuale
}
