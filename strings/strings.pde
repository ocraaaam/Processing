size(500,500);
textSize(70);
PFont oe , c,a;
oe = loadFont("OldEnglishTextMT-48.vlw");
textFont(oe);
text("Old Fashion", 10, 300);

a = createFont("Arial", 70);
c = createFont("Times New Roman", 100);
textFont(a);
text("Arial Esempio", 10,70);
textFont(c);
text("Times New Roman Esempio", 10,200);


/*
text("Stringa",10,70);
fill(0,100,150);
text("Seconda Strigna", 10,149);
fill(0,100,150,50);
text("Terza stringa", 10,210);*/
