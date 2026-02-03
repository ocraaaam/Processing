PFont oe;
String typing = "";
String saved = "";

void setup() {
  size(500, 500);
  oe = loadFont("OldEnglishTextMT-48.vlw"); // Carica il font (deve stare nella cartella "data")
  textFont(oe);
  fill(0);
}

void draw() {
  background(255);
  text("Clicca sulla canvas e scrivi. Invio per salvare.", 25, 25);
  text("Input: " + typing, 25, 200);
  text("Testo salvato: " + saved, 25, 250);
}

void keyPressed() {
  if (key == '\n' || key == ENTER) {
    // Quando premi Invio: salva il testo e svuota l'input
    saved = typing;
    typing = "";
  } 
  else if (key == BACKSPACE) {
    // Quando premi Backspace: cancella l’ultimo carattere
    if (typing.length() > 0) {
      typing = typing.substring(0, typing.length() - 1);
    }
  } 
  else if (key != CODED) {
    // Quando premi un normale carattere: aggiungilo
    typing += key;
  }
}
