public class Ball {

  private PVector _center;
  private int _xspeed;
  private int _yspeed;
  private int _size;
  private color _inside;

  public Ball(int x, int y, int s) {
    _center = new PVector(x, y);
    _size = s;
    _inside = color(255);
  }

  public Ball(int x, int y, int xs, int ys, int cs, color c) {
    _center = new PVector(x, y);
    _xspeed = xs;
    _yspeed = ys;
    _size = cs;
    _inside = 255;
  }//Ball

  public Ball(int maxX, int maxY) {
    _size = (int)random(10, 100);
    _xspeed = _yspeed = 1;
    if (random(2) >= 1) {
      _xspeed*= -1;
    }
    if (random(2) >= 1) {
      _yspeed*= -1;
    }
    _center = new PVector();
    _center.x = random(_size/2, maxX - _size);
    _center.y = random(_size/2, maxY - _size);

    //inside = color(random(255), random(255), random(255));
    _inside = 255;
  }

  public boolean isSelected(int x, int y) {
    float d = dist(this._center.x, this._center.y, x, y);
    return d <= (this._size/2);
  }
  public boolean collisionCheck(Ball other) {
    float d = dist(this._center.x, this._center.y, other._center.x, other._center.y);
    return d <= (this._size/2 + other._size);
  }

  public void display() {
    fill(_inside);
    circle(_center.x, _center.y, _size * 2);
  }//display

  private boolean hitHorizonatalWall(int left, int right) {
    return _center.x >= right - _size/2 || _center.x <= left + _size;
  }
  private boolean hitVerticalWall(int top, int bottom) {
    return _center.y >= bottom - _size/2 || _center.y <= top + _size;
  }

  public void move(int left, int right, int top, int bottom) {
    if (hitHorizonatalWall(left, right)) {
      _xspeed*= -1;
      if (_xspeed < 0) {
        _xspeed--;
      }
      else {
        _xspeed++;
      }
    }
    if (hitVerticalWall(top, bottom)) {
      _yspeed*= -1;
      if (_yspeed < 0) {
        _yspeed--;
      }
      else {
        _yspeed++;
      }
    }
    _center.x+= _xspeed;
    _center.y+= _yspeed;
  }//move

  public void move() {
    _center.x+= _xspeed;
    _center.y+= _yspeed;
  }//move

  public void move(int leftRight) {
    if (_xspeed == 0 && _yspeed == 0) {
      _center.x+= leftRight;
    }
  }//move

  public void launch(int y) {
    _yspeed = y;
  }//launch

  public boolean outOfBounds() {
    return _center.y + _size <= 0;
  }//outOfBounds

}//ball class
