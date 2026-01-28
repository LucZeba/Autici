class Home
{
  int x, y;
  boolean flagMusic;
  
  Home()
  {
    y = width/3 + 25;
    x = (width - y + 150) /3 + 25;
    flagMusic = true;
  }
  
  void drawHome() {
    backgroundImage.resize(550, 750);
    background(backgroundImage);
    
    noStroke();
    
    fill(101, 67, 33, 200);
    rect(width/2 - 175, 150, 350, 520, 15);
    
    // Naslov
    textSize(70);
    fill(0, 0, 0);
    textAlign(CENTER, CENTER);
    text("Autići", width/2, 220);
    
    // Gumbi
    int btnX = width/2 - buttonWidth/2;
    int startY = 300;
    
    drawButton(btnX, startY + 0*spaceBetweenButtons, buttonWidth, buttonHeight, "Nova igra");
    drawButton(btnX, startY + 1*spaceBetweenButtons, buttonWidth, buttonHeight, "Postavke");
    drawButton(btnX, startY + 2*spaceBetweenButtons, buttonWidth, buttonHeight, "Poredak");
    drawButton(btnX, startY + 3*spaceBetweenButtons, buttonWidth, buttonHeight, "Izlaz");
  }
  
  void mousePressed()
  {
    int btnX = width/2 - buttonWidth/2;
    int startY = 300;
    
    // Nova igra
    if (mouseX >= btnX && mouseX <= btnX + buttonWidth && 
        mouseY >= startY && mouseY <= startY + buttonHeight) { 
      if (backgroundMusic != null) backgroundMusic.stop();
      isHome = false;
      isPlayGame = true;
      playGame = new PlayGame();
    } 
    // Postavke
    else if (mouseX >= btnX && mouseX <= btnX + buttonWidth && 
             mouseY >= startY + spaceBetweenButtons && mouseY <= startY + spaceBetweenButtons + buttonHeight) {
      isSettings = true;
      isHome = false;
    } 
    // Poredak
    else if (mouseX >= btnX && mouseX <= btnX + buttonWidth && 
             mouseY >= startY + 2*spaceBetweenButtons && mouseY <= startY + 2*spaceBetweenButtons + buttonHeight) {
      isLeaderBoard = true;
      isHome = false;
    } 
    // Izlaz
    else if (mouseX >= btnX && mouseX <= btnX + buttonWidth && 
             mouseY >= startY + 3*spaceBetweenButtons && mouseY <= startY + 3*spaceBetweenButtons + buttonHeight) {
      exit();
    }
  }
}
