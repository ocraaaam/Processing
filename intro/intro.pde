size(500,500); // size della mia canvas(piano cartesiano)
background(255); // considera i 3 colori rgb
// tutto cio che viene scritto dipemnde dalla sequenziialita , prima e scritto, ptim si sovrappone il livello.
//
// red green blue
// se passo un solo parametro e come se sono tutti e 3 uguali.
// 0,0,0 equivale a nero
//255 equivale a bianco
//
point(10,10); // funzione creazoine punto
line(15,30,100,100); //line(x1,y1, x2,y2)

stroke(255,0,0); //definisice il colore del tratto (sequenzialita)
//noStroke(); elimia il tratto

fill(0,255,0); //riempie 
ellipse(200,200, 50,50); //crea 2 ellissi ,utili per creare i cerchi
// (diametro1, diametro2)


line(0,0,width,height); // diagonale width e height mi da sempre la grandezza tot della mia canvas
