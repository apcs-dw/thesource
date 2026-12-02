int NUM_ROWS = 6;
int NUM_COLS = 15;

char[][] grid;

void setup() {
  size(600, 300);

  grid = new char[NUM_ROWS][NUM_COLS];
  orderedChars(grid);
  drawGrid(grid);
}//setup

void draw() {
  background(0);
  drawGrid(grid);
}//draw

void keyPressed() {
  if (key == 'o') {
    orderedChars(grid);
  }
  if (key == 'r') {
    randomLetters(grid);
  }
}//keyPressed

void drawGrid(char[][] cd) {
  int letterSize = width / cd[0].length;
  textSize(letterSize);
  textAlign(LEFT, TOP);
  int x = 0;
  int y = 0;
  for (int r=0; r < cd.length; r++) {
    for (int c=0; c < cd[r].length; c++) {
      text(cd[r][c], x, y);
      x+= letterSize;
    }//cols
    y+= letterSize;
    x = 0;
  }//rows
}//drawGrid

void orderedChars(char[][] cd) {
  char a = '!';
  for (int r=0; r < cd.length; r++) {
    for (int c=0; c < cd[r].length; c++) {
      cd[r][c] = a;
      a++;
    }//cols
  }//rows
}//orderedChars

void randomLetters(char[][] cd) {

  for (int r=0; r < cd.length; r++) {
    for (int c=0; c < cd[r].length; c++) {
      cd[r][c] = (char)random('A', 'Z'+1);
    }//cols
  }//rows
}//orderedChars
