// 1) FUNZIONE NEGATIVO:
PImage negativo(PImage I){
  PImage R=I.copy();
  float r,g,b;
  R.loadPixels();
  for(int i=0; i<R.pixels.length; i++){
    r=255-red(R.pixels[i]);
    g=255-green(R.pixels[i]);
    b=255-blue(R.pixels[i]);   
    R.pixels[i]=color(r,g,b);
  }
  return R;
}


//2) FUNZIONE GAMMA:
PImage gamma(PImage I, float gm){
  PImage R=createImage(I.width,I.height, RGB);  
  R.loadPixels();
  I.loadPixels();
  float r,g,b;
  float c=1/pow(255,gm-1);
  for(int i=0; i<R.pixels.length; i++){
    r=c*pow(red(I.pixels[i]),gm);
    g=c*pow(green(I.pixels[i]),gm);
    b=c*pow(blue(I.pixels[i]),gm); 
    R.pixels[i]=color(r,g,b);
  } 
  R.updatePixels();
  return R;
}


// 3) FUNZIONE LOGARITMO:
PImage logaritmo(PImage I){
  PImage R=I.copy();  
  R.loadPixels();
  I.loadPixels();  
  float r,g,b;
  float C=255/log(256);  
  for(int i=0; i<R.pixels.length; i++){
    r=C*log(1+red(I.pixels[i]));
    g=C*log(1+green(I.pixels[i]));
    b=C*log(1+blue(I.pixels[i]));    
    R.pixels[i]=color(r,g,b);
  }  
  R.updatePixels(); 
  return R;
}


// 4) GRADIENTE DI COLORE:
PImage I;
float r,g,b=0;
color c;

void setup(){
  I=createImage(500,500,RGB);
  size(500,500);
  //I.loadPixels();
  for(int y=0; y<I.height; y++){
    for(int x=0; x<I.width; x++){
      r=lerp(0,255,float(x)/I.width);
      g=lerp(0,255,float(y)/I.height);
      c=color(r,g,b);
      //I.pixels[pos(x,y,I.width)]=c;
      I.set(x,y,c);
    }
  }
  //I.updatePixels();  
}

void draw(){
  image(I,0,0);
}

int pos(int x, int y, int w){
  return x+y*w;
}


//FUNZIONE WOW
PImage wow(PImage I) {
  PImage R = I.copy();
  
   for (int y = 0; y < I.height/2; y++) {
    for (int x = 0; x < I.width; x++) {

      color c1 = I.get(x, y);
      color c2 = I.get(x, y + I.height/2);

      R.set(x, y, c2);
      R.set(x , y + I.height/2, c1);
    }
  }
  
  // AGGIUNTA FONDAMENTALE: Diagonale bianca dal centro in basso a destra
  int centerX = I.width / 2;
  int centerY = I.height / 2;
  
  // Scorriamo fino alla fine dell'immagine
  for (int i = 0; centerX + i < I.width && centerY + i < I.height; i++) {
    R.set(centerX + i, centerY + i, color(255)); // Pixel bianco
  }
  
 return R; 
 
 //FUNZIONE WOW DIV 3
}PImage wow(PImage I) {

  PImage R = I.copy();
  float f = random(0, 2);

  int terzo = I.width / 3;

  // -----------------------------
  // 1) scambio terzo sinistro <-> terzo destro
  for (int y = 0; y < I.height; y++) {
    for (int x = 0; x < terzo; x++) {

      color c1 = I.get(x, y);
      color c2 = I.get(x + 2*terzo, y);

      R.set(x, y, c2);
      R.set(x + 2*terzo, y, c1);
    }
  }

  // -----------------------------
  // 2) modifica del rosso
  for (int y = 0; y < I.height; y++) {
    for (int x = 0; x < I.width; x++) {

      color c = R.get(x, y);

      float r = red(c);
      float g = green(c);
      float b = blue(c);

      // terzo sinistro: rosso / f
      if (x < terzo) {
        R.set(x, y, color(r / f, g, b));
      }
      // terzo destro: rosso * f
      else if (x >= 2*terzo) {
        R.set(x, y, color(r * f, g, b));
      }
      // terzo centrale: invariato
    }
  }

  return R;
}



//sBlock
PImage sBlock(PImage I, int h) {
  PImage R = I.copy(); // Copiamo l'immagine per non modificare l'originale
  
  // Ripetiamo 2 volte per i due quadrati
  for (int k = 0; k < 2; k++) {
    
    // Posizione casuale del centro
    int cx = int(random(R.width));
    int cy = int(random(R.height));
    
    // Calcoliamo i bordi del quadrato basandoci sul centro
    // Start e End per X e Y
    int startX = cx - h/2;
    int endX   = cx + h/2;
    int startY = cy - h/2;
    int endY   = cy + h/2;
    
    // Ciclo sui pixel del quadrato
    for (int y = startY; y < endY; y++) {
      for (int x = startX; x < endX; x++) {
        
          R.set(x, y, color(0, 255, 255)); // Azzurro (Cyan)
        }
      }
    }
  }
  
  return R;
}

//SQR qudrante coloro giallo
PImage sqr(PImage I) {
  PImage R = I.copy();
  
  for(int j = I.height/2; j<I.height; j++){
    for(int i=0; i<I.width/2; i++){
      R.set(i,j,color(255,255,0));
    }
  }
  return R;
}



// DIAGONALE META COL1 META COL2
PImage colo(PImage Im) {
  PImage base = Im.copy();
  PImage R = sqr(base);
  
  for(int x = 0; x < width; x++) {
    for (int y = 0; y < height; y++) {
    int b = (int)blue(R.get(x,y));
    int r = (int)red(R.get(x,y));
    int g = (int)green(R.get(x,y));
  
  if(x > y) {
    R.set(x,y,color(255,g,b));
  }else {
    R.set(x,y,color(r,g,255));
    }
   }
  }
  return R;
}
  




// 5) MATRICE LINEARIZZATA(MODIFICA INTENSITà ROSSO) E DIAGONALE:
PImage I;
float r,g,b;
color c,c1;
int ar;

void setup(){
  I=loadImage("lena.png");
  size(512,512);
  ar=0;
  c=color(255,255,0);
  I.loadPixels();
  for(int i=0; i<I.width; i++){
      I.pixels[pos(i,i,I.width)]=c;
  }
  I.updatePixels();
}

void draw(){
  image(I,0,0);
}

void keyPressed(){
  if(key=='r'){
    ar--;
  }else if(key=='R')  {
    ar++;
  }
  
  I.loadPixels();
  println(I.pixels.length);
  for(int i=0; i<I.pixels.length; i++){
    c1=I.pixels[i];
    c1=color(red(c1)+ar, green(c1), blue(c1));
    I.pixels[i]=c1;    
  }
  I.updatePixels();
  println(ar);
}

int pos(int x, int y, int w){
  return x+y*w;
}


// 6) ESTRAZIONE COLORE:
PImage H;
color c;
int x,y;

void setup(){
  size(500,500);
  H=loadImage("lena.png");
  H.resize(200,200);
  c=color(0);
  x=width/2-H.width/2;
  y=height/2-H.height/2; 
}

void draw(){
  background(c);
  c=H.get(mouseX-x,mouseY-y);
  println(mouseX-x);
  image(H,x,y);
}


// 7) BLUR IMMAGINE URL:
PImage I;
String url="https://media.laregione.ch/files/domains/laregione.ch/images/4by1/s_-homer-quando-va-essere-quel-pdcb.jpg";
int g=0;

void settings(){
  I=loadImage(url);
  I.resize(int(I.width/4.5),int(I.height/4.5));
  size(500,500);
} 

void draw(){
  background(0);
    image(I,0,0);
}

void keyTyped(){ 
  if(key=='+'){
    g++;
    I.filter(BLUR,g);
    println("Blur:"+g);
  }
}


// 8) PORZIONE URL:
PImage I, subI;
String url;

void setup(){
  size(432,432);
  url="https://media.laregione.ch/files/domains/laregione.ch/images/4by1/s_-homer-quando-va-essere-quel-pdcb.jpg";
  I=loadImage(url);
  I.resize(int(I.width/2.5),int(I.height/2.5));
  subI=I.get(I.width/2,I.height/2,150,150);
  I.filter(GRAY);
  image(I,0,0);
  image(subI,width/2,height/2);
  subI.save("HomerPorzione.png");
  saveFrame("disegno.png");
}

void draw(){}


// 9) RIDIMENSIONE E SALVA IMMAGINE/CANVAS:
PImage im;

void setup(){
  size(600,600);
  im=loadImage("lena.png");
  println("Larghezza: "+im.width);
  println("Altezza: "+im.height);
}

void draw(){
    background(0);
    image(im,0,0);
}

void mousePressed(){
  im.resize(im.width/2,im.height/2);
}

void keyTyped(){
  if(key=='s' || key=='S'){
    println(savePath("lenaPiccola.png"));
    im.save(savePath("out/lenaPiccola.png"));
  }  
  if(key=='c' || key=='C'){
    println("Salvo la canvas...");
    saveFrame("lenaCanvas.png");
  }
}


// 10) ISOGRAMMA-EQUALIZZAZIONE-STRETCHING CONTRAST:
PImage Im, Is, Ie;

void setup(){
  size(1536,812);
  background(0);
  Im=loadImage("lena.png");
  Im.filter(GRAY);
  Is=stretching(Im);
  Ie=equalizza(Im);
  
  image(Im,0,0);
  image(Is,512,0);
  image(Ie,1024,0);
                        //Creazione istogrammi:
  float [] H1,H2,H3;
  H1=istogramma(Im);
  H2=istogramma(Is);
  H3=istogramma(Ie);
  
  rectMode(CORNERS);
  noStroke();
  fill(255,255,0);
  for (int i=0;i<256;i++){
    rect(i*2,height-(H1[i]*256*100),i*2+2,height);
    rect(Im.width+i*2,height-(H2[i]*256*100),Im.width+i*2+2,height);
    rect(Im.width*2+i*2,height-(H3[i]*256*100),Im.width*2+i*2+2,height);
  }
}

void draw(){}
//funzione stretching:
PImage stretching(PImage I){
  PImage R=I.copy();  
  float max,min;
  R.loadPixels();  
  max=red(R.pixels[0]);
  min=red(R.pixels[0]); 
  for(int i=1; i<R.pixels.length; i++){
    if(red(R.pixels[i])<min)
    min=red(R.pixels[i]);
    
    if(red(R.pixels[i])>max)
    max=red(R.pixels[i]);
  } 
  for(int i=0; i<R.pixels.length; i++){
    R.pixels[i]=color(255*(red(R.pixels[i])-min)/(max-min));
  }  
  R.updatePixels(); 
  return R;
}
//funzione istogramma:
float [] istogramma(PImage I){
  float[] H=new float[256];
  for(int i=0; i<256; i++){
    H[i]=0;
  }  
  I.loadPixels();
  for(int i=0; i<I.pixels.length; i++){
    H[int(red(I.pixels[i]))]++;
  }  
  for(int i=0; i<256; i++){
    H[i]=H[i]/I.pixels.length;
  }  
  return  H;  
}
//funzione equalizza:
PImage equalizza(PImage I){
  PImage R=I.copy();
  float [] H=istogramma(I);
  //Istogramma cumulativo
  for(int i=1; i<256; i++)
  H[i]=H[i-1]+H[i];
    
 R.loadPixels();
 
 for(int i=0; i<R.pixels.length; i++){
   R.pixels[i]=color(255*H[int(red(R.pixels[i]))]);
 }
 R.updatePixels();  
  return R;
}


// 11) RIDIMENSIONAMENTO-INTERPOLAZIONE-MSE-PSNR:
PImage Im, Ic, Ir;
float mseO, mseP, mseR, psnrO, psnrP, psnrR;

void setup(){
  Im=loadImage("lena.png");
  Im.filter(GRAY);
  size(1536,512);
  
  Ic=Im.copy();
  Ic.resize(256,256);
  Ic.resize(512,512);
  
  Ir=Im.copy();
  Ir.resize(256,256);
  Ir=replication2x(Ir);
  
  image(Im,0,0);
  image(Ic,512,0);
  image(Ir,1024,0);
  
  mseO=MSE(Im,Im);
  mseP=MSE(Im,Ic);
  mseR=MSE(Im,Ir);
  
  psnrO=PSNR(Im,Im);
  psnrP=PSNR(Im,Ic);
  psnrR=PSNR(Im,Ir);
  
  println("MSE con se stessa:"+mseO);
  println("MSE processing:"+mseP);
  println("MSE replication 2x:"+mseR);
  
  println("PSNR con se stessa:"+psnrO);
  println("PSNR processing:"+psnrP);
  println("PSNR replication 2x:"+psnrR);
}

void draw(){}
//interpolazione nearest-neighbor:
PImage replication2x(PImage I){
  PImage R=createImage(2*I.width,2*I.height,RGB);
  
  for(int x=0; x<I.width; x++){
    for(int y=0; y<I.height; y++){
      R.set(2*x,2*y,I.get(x,y));
      R.set(2*x+1,2*y,I.get(x,y));
      R.set(2*x,2*y+1,I.get(x,y));
      R.set(2*x+1,2*y+1,I.get(x,y));
    }
  }
  return R;
}
//funzione MSE:
float MSE(PImage I1, PImage I2){
  float res=0;
  I1.loadPixels();
  I2.loadPixels();
  
  for(int i=0; i<I1.pixels.length; i++){
    res+=pow(blue(I1.pixels[i])-blue(I2.pixels[i]),2);
  }
  res=res/I1.pixels.length; 
  return res;
}
//funzione PSNR:
float PSNR(PImage I1, PImage I2){
  float res=0;
  float mse=MSE(I1,I2);  
  res=10*log(255*255/mse)/log(10); 
  return res;  
}

float log10(int x){
  return (log(x)/log(10));
}

float log2(int x){
  return (log(x)/log(2));
}


// 12) QUANTIZZAZIONE:
//funzione quantizza:
PImage quantizza(PImage I, int k){
  PImage R=I.copy();
  R.loadPixels();
  int q;
  
  for(int i=0; i<R.pixels.length; i++){
    q=floor((blue(R.pixels[i])*k)/256);
    q=int((float(q)/(k-1))*255); 
    R.pixels[i]=color(q);
  }
  R.updatePixels(); 
  return R;
}

void keyPressed(){ 
  if((key=='+') && (K<256))  {
    K++;
    image(quantizza(Im,K),512,0);
  }
  if((key=='-') && (K>2)){
    K--;
    image(quantizza(Im,K),512,0);
  }
}


// 13) BITPLANE:
PImage bitplane(PImage I, int nb){
  PImage R=I.copy();
  R.loadPixels(); 
  int x;
  int r;
  for(int i=0; i<R.pixels.length; i++){
    x=int(blue(R.pixels[i]));
    r=(x>>nb)&1;   
    R.pixels[i]=color(255*r);
  }  
  R.updatePixels();
  return R;
}

void keyPressed(){
  if((key=='+') && (K<7)){
    Ib=bitplane(Im,++K);
    image(Ib,512,0);
  }
  if((key=='-') && (K>0)){
    Ib=bitplane(Im,--K);
    image(Ib,512,0);
  }
}


// 14) MASSIMO-MINIMO-MEDIANO:
//funzione massimo:
PImage massimo(PImage I, int N){
  PImage R=createImage(I.width, I.height, RGB);
  PImage tmp;
  int off=N/2;
  float[] tmpF;  
  tmpF= new float[N*N];
  
  for(int x=0; x<I.width; x++){
    for(int y=0; y<I.height; y++){
      tmp=I.get(x-off,y-off,N,N);
      tmp.loadPixels();      
      
      for(int i=0; i<tmp.pixels.length; i++){
        tmpF[i]=green(tmp.pixels[i]);
      }      
      R.set(x,y,color(max(tmpF)));
    }
  } 
  return R;
}
//funzione minimo:
PImage minimo(PImage I, int N){
  PImage R=createImage(I.width, I.height, RGB);
  PImage tmp;
  int off=N/2;
  float[] tmpF;  
  int xs;
  int ys;
  
  for(int x=0; x<I.width; x++){
    for(int y=0; y<I.height; y++){      
      xs=x-off;
      ys=y-off;      
      //tmp=I.get(x-off,y-off,N,N);
      tmp=I.get(max(0,xs),max(0,ys),min(N,min(N+xs,I.width-xs)),min(N,min(N+ys,I.height-ys)));
      tmp.loadPixels();      
      tmpF=new float[tmp.pixels.length];
      
      for(int i=0; i<tmp.pixels.length; i++){
        tmpF[i]=green(tmp.pixels[i]);
      }      
      R.set(x,y,color(min(tmpF)));
    }
  }   
  return R;
}
//funzione mediano:
PImage mediano(PImage I, int N){
  PImage R=createImage(I.width, I.height, RGB);
  PImage tmp;
  int off=N/2;
  float[] tmpF;
  float med;
  int xs;
  int ys;
  
  for(int x=0; x<I.width; x++){
    for(int y=0; y<I.height; y++){      
      xs=x-off;
      ys=y-off;      
      //tmp=I.get(x-off,y-off,N,N);
      tmp=I.get(max(0,xs),max(0,ys),min(N,min(N+xs,I.width-xs)),min(N,min(N+ys,I.height-ys)));
      tmp.loadPixels();      
      tmpF=new float[tmp.pixels.length];      
      
      for(int i=0; i<tmp.pixels.length; i++){
        tmpF[i]=green(tmp.pixels[i]);
      }      
      tmpF=sort(tmpF);
      int s=tmp.pixels.length;      
      
      if(s%2==1)
      med=tmpF[s/2];
      else{
        med=(tmpF[s/2]+tmpF[s/2-1])/2;
      }         
      R.set(x,y,color(med));
    }
  } 
  return R;
}


// 15) CONVOLUZIONE:
PImage Im, In3, In5, Il, Is, IsX;
//creo i kernel
float n3=1/9.0;
float[][] nbox3={{n3, n3, n3},
                  {n3, n3, n3},
                  {n3, n3, n3}};

float n5=1.0/25;
float[][] nbox5={{n5,n5,n5,n5,n5},
                  {n5,n5,n5,n5,n5},
                  {n5,n5,n5,n5,n5},
                  {n5,n5,n5,n5,n5},
                  {n5,n5,n5,n5,n5}};

float[][] lapl={ {-1,0,-1},
                  {0,4,0},
                  {-1,0,-1}};

float[][] sobX={ {-1,-2,-1},
                  {0,0,0},
                  {1,2,1}};
                  
float[][] sharp={{-1,0,-1},
                  {0,5,0},
                  {-1,0,-1}};
                  
float[][] random={{2,-2,-3},
                  {2,-1,0.5},
                  {-1,4,2}};

float[][] convoluzione(PImage I, float[][] K){
  float[][] R=new float[I.height][I.width];
  //kernel MxN
  int M=K.length;
  int N=K[0].length;  
  PImage tmp;
  float res;
  
  for(int x=0; x<I.width; x++){
    for(int y=0; y<I.height; y++){
      tmp=I.get(x-N/2, y-M/2, N, M);
      res=0;
      
      for(int p=0; p<N; p++){
        for(int q=0; q<M; q++){
          res=res+green(tmp.get(p,q))*K[q][p];
        }
      }     
      R[y][x]= res;    
    }
  }  
  return R;
}

PImage converti(float[][] F){
  PImage R=createImage(F[0].length,F.length,RGB);
  float res=0;
  for(int x=0; x<R.width; x++){
    for(int y=0; y<R.height; y++){
      res=constrain(F[y][x],0,255);
      R.set(x,y,color(res));
    }
  }  
  return R;
}


// 16) SCALING FOWARD MAPPING - INVERSE MAPPING:
//foward mapping:
PImage scaleF(PImage I, float cx, float cy){
  PImage R=I.copy();
  R.loadPixels();
  for(int i=0; i<R.pixels.length; i++){
    R.pixels[i]=color(0);
  }  
  float x,y;
  float v1,w1;
  
  for(int v=0; v<I.width; v++){
    for(int w=0; w<I.height; w++){
        v1=v-I.width/2;
        w1=w-I.height/2;
        
        x=v1*cx;
        y=w1*cy;
        
        x=x+I.width/2;
        y=y+I.height/2;        
        R.set(round(x),round(y),I.get(v,w));
    }
  }
  R.updatePixels();
  return R;
}

//inverse mapping:
PImage scaleI(PImage I,float cx, float cy){
  PImage R=I.copy();
  R.loadPixels();
  for(int i=0; i<R.pixels.length; i++){
    R.pixels[i]=color(0);
  }  
  float v,w;
  float x1,y1;
  
  for(int x=0; x<I.width; x++){
    for(int y=0; y<I.height; y++){
      x1=x-I.width/2;
      y1=y-I.height/2;
      
      v=x1*1/cx;
      w=y1*1/cy;
      
      v=v+I.width/2;
      w=w+I.height/2;      
      R.set(x,y,I.get(round(v),round(w)));    
    }
  }  
  R.updatePixels(); 
  return R;
}

void keyPressed(){
  if(key=='+'){
    scale+=.1;
  }
  if(key=='-'){
    scale-=.1;
  }    
  Ir=scaleF(Im,scale,scale);
  image(Ir,0,0);  
  Iri=scaleI(Im,scale,scale);
  image(Iri,512,0);
}


// 17) ROTAZIONE FOWARD MAPPING-INVERSE MAPPING:
PImage rotateF(PImage I, float theta){
  PImage R=I.copy();
  R.loadPixels();
  for(int i=0; i<R.pixels.length; i++){
    R.pixels[i]=color(0);
  }
  float x,y;
  float v1,w1;
  
  for(int v=0; v<I.width; v++){
    for(int w=0; w<I.height; w++){
        v1=v-I.width/2;
        w1=w-I.height/2;
        
        x=v1*cos(theta)-w1*sin(theta);
        y=v1*sin(theta)+w1*cos(theta);
        
        x=x+I.width/2;
        y=y+I.height/2;        
        R.set(round(x),round(y),I.get(v,w));
    }
  } 
  R.updatePixels(); 
  return R;
}

PImage rotateI(PImage I, float theta){
  PImage R=I.copy();
  R.loadPixels();
  for(int i=0; i<R.pixels.length; i++){
    R.pixels[i]=color(0);
  }
  
  float v,w;
  float x1,y1;
  
  for(int x=0; x<I.width; x++){
    for(int y=0; y<I.height; y++){
      x1=x-I.width/2;
      y1=y-I.height/2;
      
      v=x1*cos(theta)+y1*sin(theta);
      w=-x1*sin(theta)+y1*cos(theta);
      
      v=v+I.width/2;
      w=w+I.height/2;
      R.set(x,y,I.get(round(v),round(w))); 
    }
  }
  R.updatePixels();  
  return R;
}

void keyPressed(){
  if(key=='+'){
    ang+=5;
  }
  
  if(key=='-'){
    ang-=5;
  } 
  ang=ang%360;
  
  Ir=rotateF(Im,radians(ang));
  image(Ir,0,0);
  
  Iri=rotateI(Im,radians(ang));
  image(Iri,512,0);
}


//FILTRI TERMINATI; FUNZIONI:

// 17) RIMBALZO AI BORDI:
if(pos>width || pos<0)
    dir=-dir;
  
  pos+=dir*vel;

  
// 18) GRAVITà:
int r=50;
float y=r;
float speed=0;
float g=0.1;
int x;

void setup(){
  size(800,800);
  ellipseMode(RADIUS);
  x=width/2;
}

void draw(){
  background(255);
  fill(255,0,0);
  stroke(0,0,255);
  ellipse(x,y,r,r);
  
  y=y+speed;
  if(y>height-25){
    speed=int(speed*-0.65);
    y=height-25;   
  }else{
    speed=speed+g;
  }  
   println(speed);  
}


// 19) PUPILLA:
int raggio=50;
float lato=raggio*sqrt(2);
float r_p=5;
float move=lato/2-r_p;

void setup(){
  size(500,500);
  ellipseMode(RADIUS);
}

void draw(){
  background(100);
  fill(255);
  ellipse(width/2,height/2,raggio,raggio);
  fill(0);
  float x=map(mouseX,0,width,-move,move);
  float y=map(mouseY,0,height,-move,move);
  ellipse(x+width/2,y+height/2,r_p,r_p);  
}

// 20) SCIA:
float x,y;
void setup(){
  size(700,700);
  noStroke();
  frameRate(2); 
}

void draw(){
  //background(0);
  fill(0,25);
  rect(0,0,width,height);
  x=lerp(x,mouseX,0.1);
  y=lerp(y,mouseY,0.1);
  fill(255);
  ellipse(x,y,60,60);
}

// 21) LERP:
size(700,700);
strokeWeight(5);
int x1=10;
int y1=10;
int x2=300;
int y2=300;
line(x1,y1,x2,y2);

for(int i=1; i<10; i++){
  strokeWeight(15);
  stroke(255,0,0);
  float perc=i/10.0;
  float x=lerp(x1,x2,perc);
  float y=lerp(y1,y2,perc);  
  point(x,y);
}


// 22) PACMAN:
//variabili
int dir=1;
int v=4;
int r=40;
int x=r;
int a=30;
int dira=-1;

void setup(){
  size(500,500);
  ellipseMode(RADIUS);
}
void draw(){  
 background(0);
 fill(255,225,0);
 //controllo posizione PACMAN
 if(dir==1)
 arc(x,height/2,r,r,radians(a),radians(360-a));
 else
 arc(x,height/2,r,r,radians(180+a),radians(360+180-a));
 
 fill(0);
 ellipse(x,height/2-20,3,3);
 //valori limite canvas
 if(x>=width-r || x<r){
   dir=-dir;
 }
 a+=dira;
 //valori limite angolo apertura
 if(a<0 || a>30){
   dira=-dira;
 } 
 x+=dir*v;
}


// 23) SHEAR X-Y:
float shX=0.1;
float shY=0.1;
void setup(){
  background(255);
  fill(0,255,0);
  stroke(255,0,0);
  strokeWeight(5);
  rectMode(CENTER);
  size(500,500);
}

void draw(){
  background(255);
  translate(width/2,height/2);
  shearX(shX);
  shearY(shY);
  rect(0,0,150,150);
  shX+=0.01;
  shY+=0.01;
}


// 24) SCIA RIVOLUZIONE:
float rotAngle=10;
void setup(){
  size(600,600);
  frameRate(10);
}

void draw(){
  fill(255,50);
  rect(0,0,width,height);
  translate(width/2,height/2);
  rotate(radians(rotAngle));
  noStroke();
  fill(255,0,0);
  ellipse(250,0,20,20);
  rotAngle+=20;  
}


// 25) ROTAZIONE QUADRATI:
int a1=0;
int a2=0;
void setup(){
  size(500,500);
  rectMode(CENTER);
}
void draw(){
  background(0);  
  
  pushMatrix();
  translate(width/2,height/2);
  rotate(radians(a1));
  fill(255);
  rect(0,0,50,50);
  rect(0,0,50,50);
  popMatrix();
   
  pushMatrix();
  translate(width/2+80,height/2);
  rotate(radians(a2));
  fill(255,0,0);
  rect(0,0,50,50);
  popMatrix();
  
  a1++;
  a2=a2+4;
}

// 26) ROTAZIONE E RIVOLUZIONE:
void setup(){
  size(500,500);
}
void draw(){
  background(0);
  translate(width/2, height/2);
  fill(255);
  noStroke();
  rotate(millis()*0.001*TWO_PI/10);
  
  translate(80,0);
  rotate(millis()*0.001*TWO_PI);
  
  ellipse(0,0,40,40);
  strokeWeight(5);
  stroke(255,0,0);
  line(0,0,20,0);
}


// 27) SCRITTURA CANVAS: 
PFont f;
String typing="";
String saved="";
int indent=25;

void setup(){
  size(500,500);
  f=createFont("Calibri",16);
  textFont(f);
  fill(0);
}

void draw(){
  background(255);
  text("Scrivi sulla canvas, \nInvio per salvare.", indent,40);
  text("Input: "+typing, indent,190);
  text("Testo salvatp: "+saved, indent,230);  
}

void keyPressed(){
  if(key == '\n'){
    saved=typing;
    typing="";
  }else if(key==BACKSPACE){
    typing=typing.substring(0,typing.length()-1);
  }else{
    typing=typing+key;
  }
}


// 28) CREATE FONT:
size(1000,500);
PFont c,a;
a=createFont("Arial",50);
c=createFont("Times New Roman",120);
textFont(a);
text("XXXXXXXXXX",10,70);
textFont(c);
text("YYYYYYYYYY", 10, 180);
