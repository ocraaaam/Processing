size(1050, 500);
background(255);
noFill();
int raggio=30;
int d=raggio*2;
for (int center = raggio; center<width; center+=raggio){
  if((d<width) && (d<height))
  ellipse(center, height/2, d,d);
  d+=raggio*2;
  
}
