//PImage e un oggetto, l'immagina setssa trattata come matrice. x colonne y righe
//I.get(x,Y) rappresente un punto dell immagine (((I.get(x.N/2, y-M/2,N,M))) = intorno di un punto centrale

//prendo immagine la trasfprmo in array di array, applio il filtro la ritrasformo in immagune

PImage Im, In3, In5, Il, Is, IsR;

// creo i Kernel






void setup() {
  
  size(1536,1024);
  
  Im = loadImage("lena.png");
  Im.filter(GRAY);
  
}
  
  
  void draw(){
   
  float [][] convoluzione(Pimage I, float[][] K){
  
  }
}
