public class Block {

  private PVector _position;
  private int _width;
  private int _height;
  private color _color;

  public Block(PVector p, double w, double h) {
    _position = p;
    _width = (int)w;
    _height = (int)h;
    _color = COLORS[ (int)random(3) ] ;
  }//constructor


  public void display() {
    strokeWeight(3);
    fill(_color);
    rect(_position.x, _position.y, _width, _height);
    line(0, _position.y, width, _position.y);
    line(0, _position.y + _height, width, _position.y + _height);
    line(_position.x, 0, _position.x, height);
    line(_position.x + _width, 0, _position.x + _width, height);
  }//display

  public void resize(double w, double h) {
    _width = (int)w;
    _height = (int)h;
  }//resize

  public boolean isSelected(double x, double y) {
    boolean insideX = x >= _position.x && x <= _position.x + _width;
    boolean insideY = y >= _position.y && y <= _position.y + _height;
    return insideX && insideY;
  }//isSelected

}//Block
