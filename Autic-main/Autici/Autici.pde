import processing.sound.*;
import java.util.Arrays;
import java.io.*;
import java.lang.*;
import java.util.*;

SoundFile backgroundMusic, playGameMusic, car_crash, boom, gemSound, heartSound, bananaSound, outSound, mudSound;

PImage backgroundImage;

int selectedTrack = 1;

int  buttonWidth, buttonHeight, spaceBetweenButtons;

int score;

int idOdabirAutica = 0, brojAutica = 2; //hardkodirano

boolean musicOn = false;

String currentScreen = "Home";

String playerName = "player";

PFont font;

//---------------------------------------------------KLASE---------------------------------------------------//
Home home;
boolean isHome = true;
PlayGame playGame;
boolean isPlayGame = false;
GameOver gameOver;
boolean isGameOver = false;
Settings settings;
boolean isSettings = false;
LeaderBoard leaderBoard;
boolean isLeaderBoard = false;

//-------------------------------------------------SETUP-------------------------------------------------//
void setup()
{
  size(550, 750);
  pixelDensity(1);
  frameRate(50);

  //font
  font = createFont("Ubuntu-B.ttf", 128);
  textFont(font);

  //glazba
  //play, loop, pause
  backgroundMusic = new SoundFile(this, "background_music.mp3");
  playGameMusic = new SoundFile(this, "playGame_music.mp3");
  car_crash = new SoundFile(this, "car_crash.mp3");
  boom = new SoundFile(this, "boom.mp3");
  gemSound = new SoundFile(this, "gemSound.mp3");
  heartSound = new SoundFile(this, "heartSound.mp3");
  bananaSound = new SoundFile(this, "banana_slip.mp3");
  outSound = new SoundFile(this, "van_screena.mp3");
  mudSound = new SoundFile(this, "blato_sound.mp3");


  //background
  backgroundImage = loadImage("pozadina.jpg");

  //buttonsi
  buttonWidth = width/3;
  buttonHeight = 50;
  spaceBetweenButtons = 80;

  //home
  home = new Home();

  //settings
  settings = new Settings();

  //leadBoard
  leaderBoard = new LeaderBoard();
}


//-------------------------------------------------DRAW-------------------------------------------------//
void draw()
{
  if (isHome) {
    home.drawHome();
  } else if (isPlayGame) {
    playGame.drawPlayGame();
  } else if (isGameOver) {
    gameOver.drawGameOver();
  } else if (isLeaderBoard) {
    leaderBoard.drawLeadBoard();
  } else if (isSettings) {
    settings.drawSettings();
  }
}


//-------------------------------------------------keyPressed-------------------------------------------------//
//kretanje autica gore, dolje, lijevo i desno na pritisak tipki
void keyPressed()
{
  if (isPlayGame) {
    playGame.keyPressed();
  } else if (isGameOver) {
    gameOver.keyPressed();
  } 
}


//-------------------------------------------------mousePressed-------------------------------------------------//
void mousePressed()
{
  if (isHome) {
    home.mousePressed();
  } else if (isPlayGame) {
    playGame.mousePressed();
  } else if (isGameOver) {
    gameOver.mousePressed();
  } else if (isLeaderBoard) {
    leaderBoard.mousePressed();
  } else if (isSettings) {
    settings.mousePressed();
  }
}


//-------------------------------------------------drawButtons-------------------------------------------------//
//buttoni za menu
void drawButtons(String[] labelsForButtons, int x, int y)
{
  for (int i=0; i<labelsForButtons.length; i++)
  {
    pushMatrix();
    strokeWeight(0);
    boolean mouseOver = mouseX >= x && mouseX <= x + buttonWidth && mouseY >= y + i*spaceBetweenButtons && mouseY <= y + buttonHeight + i*spaceBetweenButtons;
    fill(mouseOver ? #0000FF : #00BFFF);
    rect(x, y + i * spaceBetweenButtons, buttonWidth, buttonHeight);
    fill(0);
    textAlign(CENTER, CENTER);
    textSize(24);
    text(labelsForButtons[i], x + buttonWidth / 2, y + buttonHeight / 2  + i * spaceBetweenButtons);
    popMatrix();
  }
}

void drawNameButton(String labelForButton, int x, int y) {
    noStroke();
    fill(100);
    rect(x, y, buttonWidth, buttonHeight, 10);
    
    fill(labelForButton.equals("player") ? 50 : 255);
    textAlign(CENTER, CENTER);
    textSize(24);
    text(labelForButton, x + buttonWidth / 2, y + buttonHeight / 2);
 }

  void drawButton(int x, int y, int w, int h, String label) {
    boolean mouseOver = mouseX >= x && mouseX <= x + w && mouseY >= y && mouseY <= y + h;
    
    fill(mouseOver ? color(139, 0, 0) : color(178, 34, 34)); // tamno crvena
    rect(x, y, w, h, 10);
    
    fill(255);
    textSize(26);
    textAlign(CENTER, CENTER);
    text(label, x + w/2, y + h/2);
  }

void drawTrackButton(int x, int y, int trackNum, String imageName) {
  if (selectedTrack == trackNum) {
    stroke(0, 255, 0);
    strokeWeight(4);
  } else {
    noStroke();
  }
  fill(100);
  rect(x, y, 70, 70, 10);
  PImage trackImg = loadImage(imageName);
  trackImg.resize(60, 60);
  image(trackImg, x + 5, y + 5);
}


//-------------------------------------------------crtanje back gumba i exit gumba-------------------------------------------------//
void drawBackButton()
{
  pushMatrix();
  stroke(0);
  fill(overCircleButton(40, height-40, 60) ? 120 :255);
  strokeWeight(1);
  circle(40, height-40, 60); //krug
  popMatrix();
  drawArrow(55, height-40, 30, 180); //strelica unutar kruga
}

void drawExitButton()
{
  pushMatrix();
  stroke(0);
  //fill(overCircleButton(width - 40, 40, 60) ? 120 :255);
  strokeWeight(0);
  //circle(width - 40, 40, 60); //krug height-40
  strokeWeight(5);
  stroke(#EE1111);
  line(width - 60, 20, width-20, 60); //X unutar kruga //height-60 height-20 y koordinate
  line(width - 20, 20, width-60, 60);
  popMatrix();
}

//STRELICA
//https://forum.processing.org/one/topic/drawing-an-arrow.html
void drawArrow(float cx, float cy, float len, float angle) {
  pushMatrix();
  strokeWeight(10);
  stroke(0);
  translate(cx, cy);
  rotate(radians(angle));
  line(0, 0, len, 0);
  line(len, 0, len - 8, -8);
  line(len, 0, len - 8, 8);
  popMatrix();
}



//-------------------------------------------------overCircleButton-------------------------------------------------//
//fja za prepoznavanje nalazi li se mis iznad gumba koji je oblika tipa krug
//sluzi kao pomoc pri prepoznavanju je li pritisnut gumb za povratak (Back (u nasem slucaju povratak na Home) i Exit buttonsi)
boolean overCircleButton(float x, float y, float diam)
{
  if (sqrt(sq(x - mouseX) + sq(y - mouseY)) < diam/2 ) {
    return true;
  } else {
    return false;
  }
}



//-------------------------------------------------leaderBoardTxt-------------------------------------------------//
//ucitavanje datoteke leaderboard.txt potrebne za ispis ljestvice poretka
void leaderBoardTxt()
{
  String[] lines;
  String data = score + " "  + playerName + " " + day()+"."+month()+"."+year()+".-"+hour()+":"+minute()+":"+second(); //string koji zelimo dodati u datoteku
  lines = loadStrings("leaderboard.txt");
  PrintWriter writer = createWriter("leaderboard.txt"); // novi text file
  for (int i = 0; i < lines.length; i++) {
    String[] spl = split(lines[i], "\n"); //splitanje novog reda
    writer.println(String.valueOf(spl[0]));
  }
  writer.println(data);
  writer.flush();
  writer.close(); // zatvori
}
