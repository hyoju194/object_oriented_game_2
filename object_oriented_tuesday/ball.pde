class Ball {
  PVector position;
  float size;
  float speed;

  Ball() {
    position = new PVector(400,480);
    size = 20;
    speed = 3;
  }

void moveLeft() {
  position.x -= speed;
}

void moveRight() {
  position.x += speed;
}

void moveUp() {
  position.y -= speed;
}

void moveDown() {
  position.y += speed;
}

  void display() {
    fill(255, 0, 0);
    ellipse(position.x, position.y, size, size);
  }

  void stayInBounds() {
    if (position.x < size) {
      position.x = size;
    }
    if (position.x > width - size) {
      position.x = width - size;
    }
    if (position.y < size) {
      position.y = size;
    }
    if (position.y > height - size) {
      position.y = height - size;
    }
  }
  boolean hitWall(Wall w) {
  if (position.x >= w.x && position.x <= w.x + w.w && position.y >= w.y && position.y <= w.y + w.h) {
    return true;
  }
  return false;
}
}
