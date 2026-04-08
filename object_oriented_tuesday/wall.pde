class Wall {
  float x;
  float y;
  float w;
  float h;

  Wall(float startX, float startY, float startW, float startH) {
    x = startX;
    y = startY;
    w = startW;
    h = startH;
  }

  void display() {
    noStroke();
    fill(80, 80, 120);
    rect(x, y, w, h);
  }
}
