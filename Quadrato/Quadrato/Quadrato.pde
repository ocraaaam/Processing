size(700,700);
noFill();
stroke(0);
ellipseMode(CORNER); // permette di ridefinere in maniere diversa il modo di  definire ellipse
//in questo caso, inizia a definire il cerchip come se fosse inscritto in un quadrato
ellipseMode(RADIUS);
ellipse(150,150,150,150);
rectMode(CENTER); //di default e conrer
rect(150,150,150,150);
println(CORNER);
print(CORNER);
print(RADIUS);
