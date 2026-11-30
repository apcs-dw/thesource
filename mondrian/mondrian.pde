color[] COLORS = {#fff001, #ff0101, #0101fd};

ArrayList<Block> blocks;
PVector currentCorner;
boolean removal = false;

void setup() {
  size(600, 600);
}//Setup

void draw() {
  background(#f9f9f9);
  drawBlocks();
}//draw

void keyPressed() {
  if (key == 'd') {
    removal = !removal;
  }
  if (key == 'r') {
  }
}//keyPressed

void mousePressed() {

}//mousePressed
void mouseDragged() {
}//mouseDragged
void mouseReleased() {
  if ( !removal ) {
    currentCorner = null;
  }
}//mouseReleased

void drawBlocks() {
}//drawBlocks

void removeBlock(float x, float y) {
}//removeBlock
