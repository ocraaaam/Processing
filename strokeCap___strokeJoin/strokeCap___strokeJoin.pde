size(700,700);

background(255);
strokeWeight(35);
line(50,25,150,150);
strokeCap(SQUARE);
line(150,25,250,150);
strokeCap(PROJECT);
line(250,25,350,150);
strokeCap(ROUND);
line(350,25,450,150);
strokeCap(SQUARE);

strokeWeight(15);
rect(50,325,70,70);
strokeJoin(MITER);
rect(150,325,70,70);
strokeJoin(ROUND);
rect(250,325,70,70);
strokeJoin(BEVEL);
rect(350,325,70,70);
strokeJoin(MITER);
