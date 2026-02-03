int pos = 0;


void setup(){
  size(500,500);
}

void draw(){
  background(255);
  /*if(pos>width)
  pos=0;*/
  line(pos%width,20,pos%width,height-20); // con il modulo torna indietro (sara compreso tra 0 e 500)
  pos+=3;
}
