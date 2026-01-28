class GameOver
{
  int x, y;
  String[] labelsForButtons = new String[2];
  boolean flagMusic;
  boolean writing;
  
  GameOver()
  {
    writing = false;
    y = width / 3 + 25;
    x = (width - y + 150) / 3 + 25;
    flagMusic = true;
    labelsForButtons[0] = "Nova igra";
    labelsForButtons[1] = "Izbornik";
  }
  
  void drawGameOver()
  {
    if (flagMusic == true && musicOn == true) {
      flagMusic = false;
      backgroundMusic.loop();
    }
    
    backgroundImage.resize(550, 750);
    background(backgroundImage);
    
    noStroke();
    
    // Smeđi pravokutnik
    fill(101, 67, 33, 200);
    rect(width/2 - 175, 150, 350, 520, 15);
    
    // Naslov
    textSize(50);
    textAlign(CENTER, CENTER);
    fill(0);
    text("GAME OVER!", width/2, 220);
    
    // **SCORE ISPOD GAME OVER**
    textSize(30);
    fill(255);
    text("Score: " + score, width/2, 270);
    
    // Tekst
    textSize(20);
    text("Upišite svoje ime:", width/2, 320);
    
    // Textbox za ime
    drawNameButton(playerName, width/2 - buttonWidth/2, 360);
    
    // Gumbi
    int btnX = width/2 - buttonWidth/2;
    drawButton(btnX, 460, buttonWidth, buttonHeight, "Nova igra");
    drawButton(btnX, 460 + spaceBetweenButtons, buttonWidth, buttonHeight, "Izbornik");
    
    drawExitButton();
  }
  
  void keyPressed()
  {
    if (key >= 'A' && key <= 'Z' || key >= 'a' && key <= 'z' || key == ' ' || key == BACKSPACE) {
      if (writing == false) {
        playerName = "";
        writing = true;
      }
      if (textWidth(playerName) < buttonWidth - 70 && key != BACKSPACE) {
        playerName += key;
      } else if (key == BACKSPACE && playerName.length() > 0) {
        playerName = playerName.substring(0, playerName.length()-1);
      }
    }
  }
  
  void mousePressed()
  {
    int btnX = width/2 - buttonWidth/2;
    
    // Nova igra
    if (mouseX >= btnX && mouseX <= btnX + buttonWidth && 
        mouseY >= 460 && mouseY <= 460 + buttonHeight) {
      leaderBoardTxt();
      backgroundMusic.stop();
      isPlayGame = true;
      playGame = new PlayGame();
      isGameOver = false;
      playerName = "player";
      writing = false;
    } 
    // Izbornik
    else if (mouseX >= btnX && mouseX <= btnX + buttonWidth && 
             mouseY >= 460 + spaceBetweenButtons && mouseY <= 460 + spaceBetweenButtons + buttonHeight) {
      leaderBoardTxt();
      isHome = true;
      isGameOver = false;
      playerName = "player";
      writing = false;
    } 
    // Exit
    else if (overCircleButton(width - 40, 40, 60) == true) {
      leaderBoardTxt();
      exit();
    }
  }
}
