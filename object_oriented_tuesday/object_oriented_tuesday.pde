float BtnLeftX, BtnLeftY;
float BtnRightX, BtnRightY;
float BtnUpX, BtnUpY;
float BtnDownX, BtnDownY;

boolean leftOn = false;
boolean rightOn = false;
boolean upOn = false;
boolean downOn = false;

String gameState;

Ball ball;
ArrayList<Wall> walls;   // 벽들을 저장할 리스트

void setup() {
  size(700, 500);
  gameState = "START";

  BtnLeftX = 10;
  BtnLeftY = 450;

  BtnRightX = 110;
  BtnRightY = 450;

  BtnUpX = 60;
  BtnUpY = 400;

  BtnDownX = 60;
  BtnDownY = 450;

  ball = new Ball();

  // 벽 리스트 만들기
  walls = new ArrayList<Wall>();

  // 벽 추가하기
  walls.add(new Wall(0,0, 40, 60));
  walls.add(new Wall(80, 0, 80, 60));
  walls.add(new Wall(200, 0, 120, 60));
  walls.add(new Wall(360, 0 , 120, 60));
  walls.add(new Wall(520, 0, 80, 60));
  walls.add(new Wall(640, 0, 80, 60));
  
  walls.add(new Wall(0,100, 100, 60));
  walls.add(new Wall(140, 100, 60, 60));
  walls.add(new Wall(240, 100, 100, 60));
  walls.add(new Wall(380, 100 , 80, 60));
  walls.add(new Wall(500, 100, 120, 60));
  walls.add(new Wall(660, 100, 80, 60));
  
  walls.add(new Wall(0,200, 60, 60));
  walls.add(new Wall(100, 200, 120, 60));
  walls.add(new Wall(260, 200, 40, 60));
  walls.add(new Wall(340, 200 , 160, 60));
  walls.add(new Wall(540, 200, 120, 60));
  
  walls.add(new Wall(0,300, 40, 60));
  walls.add(new Wall(80, 300, 80, 60));
  walls.add(new Wall(200, 300, 120, 60));
  walls.add(new Wall(360, 300 , 120, 60));
  walls.add(new Wall(520, 300, 80, 60));
  walls.add(new Wall(640, 300, 80, 60));
  
  walls.add(new Wall(210,400, 50, 60));
  walls.add(new Wall(300, 400 , 100, 60));
  walls.add(new Wall(440, 400, 120, 60));
  walls.add(new Wall(600, 400, 100, 60));
  
  walls.add(new Wall(0, 380, 170, 10));
  walls.add(new Wall(160, 380, 10, 120));
  
;
}

void draw() {
  background(220);

  if (gameState == "START") {
    startGame();
  } else if (gameState == "PLAY") {
    playGame();
  } else if (gameState == "END") {
    endGame();
  }
}

void startGame() {
  textAlign(CENTER);
  textSize(18);
  fill(0);
  text("Click Anywhere to Play!", width/2, height/2);

  if (mousePressed == true) {
    gameState = "PLAY";
  }
}

void playGame() {

  if (leftOn) {
    ball.moveLeft();
  }
  if (rightOn) {
    ball.moveRight();
  }
  if (upOn) {
    ball.moveUp();
  }
  if (downOn) {
    ball.moveDown();
  }

  ball.stayInBounds();

  // 벽 먼저 그리기
  for (Wall w : walls) {
    w.display();
  }

  // 공 그리기
  ball.display();
  
  for (Wall w : walls) {
  if (ball.hitWall(w)) {
    gameState = "END";
  }
}

  // 버튼 그리기
  if (leftOn) fill(255);
  else fill(150);
  rect(BtnLeftX, BtnLeftY, 40, 40);

  if (rightOn) fill(255);
  else fill(150);
  rect(BtnRightX, BtnRightY, 40, 40);

  if (upOn) fill(255);
  else fill(150);
  rect(BtnUpX, BtnUpY, 40, 40);

  if (downOn) fill(255);
  else fill(150);
  rect(BtnDownX, BtnDownY, 40, 40);

  // 화살표 그리기
  fill(0);
  rect(30, 465, 15, 10);
  triangle(30, 460, 20, 470, 30, 480);

  rect(75, 455, 10, 15);
  triangle(70, 470, 80, 480, 90, 470);

  rect(75, 420, 10, 15);
  triangle(70, 420, 80, 410, 90, 420);

  rect(115, 465, 15, 10);
  triangle(130, 460, 140, 470, 130, 480);
}

void endGame() {
  
}

void mousePressed() {
  if (gameState == "PLAY") {
    if (mouseX > BtnLeftX && mouseX < BtnLeftX + 40 && mouseY > BtnLeftY && mouseY < BtnLeftY + 40) {
      leftOn = true;
    }
    if (mouseX > BtnRightX && mouseX < BtnRightX + 40 && mouseY > BtnRightY && mouseY < BtnRightY + 40) {
      rightOn = true;
    }
    if (mouseX > BtnUpX && mouseX < BtnUpX + 40 && mouseY > BtnUpY && mouseY < BtnUpY + 40) {
      upOn = true;
    }
    if (mouseX > BtnDownX && mouseX < BtnDownX + 40 && mouseY > BtnDownY && mouseY < BtnDownY + 40) {
      downOn = true;
    }
  }
}

void mouseReleased() {
  leftOn = false;
  rightOn = false;
  upOn = false;
  downOn = false;
}
