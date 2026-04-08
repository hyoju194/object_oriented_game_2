class Ball {
  PVector position;
  float size;
  float speed;

  Ball() {
    position = new PVector(width/2, height/2);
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
}
