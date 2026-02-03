float [] r = new float[5];


void setup(){
  size(800,800);
  for(int i = 0; i<r.length; i++){
    r[i] = i *100;
  }
}

void draw(){
  if(mousePressed){
  for(int i =r.length-1; i>=0; i--){
    fill(random(0,255),random(0,255),random(0,255));
    ellipse(width/2,height/2, r[i], r[i]);
  }  
  
  
  }
}

/*void mousePressed(){ i listener bloccano i draw
  noLoop();
}

void mouseReleased(){
  loop();
}*/
