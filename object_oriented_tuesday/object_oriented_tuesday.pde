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
}

void draw() {
  background(220);

  if (gameState==("START")) {
    startGame();
  } else if (gameState==("PLAY")) {
    playGame();
  } else if (gameState==("END")) {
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
  ball.display();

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
  if (gameState==("PLAY")) {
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
