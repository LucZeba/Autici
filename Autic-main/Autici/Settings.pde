class Settings
{
  int x, y;

  boolean flagMusic;

  Settings()
  {
    y = height - 650 + 120;
    x = (width - y + 150) /3;
    flagMusic = true;
  }
  void drawSettings() {
    backgroundImage.resize(550, 750);
    background(backgroundImage);
    
    noStroke();
    
    fill(101, 67, 33, 200);
    rect(width/2 - 175, 80, 350, 700, 15);
    
    textSize(50);
    fill(0);
    textAlign(CENTER, CENTER);
    text("Postavke", width/2, 130);
    
    // === ODABIR AUTICA ===
    textSize(28);
    fill(255);
    text("Odabir autića:", width/2, 200);
    
    // Autic 1
    if (idOdabirAutica == 0) {
      stroke(0, 255, 0);
      strokeWeight(4);
    } else {
      noStroke();
    }
    fill(100);
    rect(width/2 - 130, 230, 80, 80, 10);
    PImage car1 = loadImage("car0.png");
    car1.resize(60, 60);
    image(car1, width/2 - 120, 240);
    
    // Autic 2
    if (idOdabirAutica == 1) {
      stroke(0, 255, 0);
      strokeWeight(4);
    } else {
      noStroke();
    }
    fill(100);
    rect(width/2 + 50, 230, 80, 80, 10);
    PImage car2 = loadImage("car1.png");
    car2.resize(60, 60);
    image(car2, width/2 + 60, 240);
    
    // === ODABIR STAZE - 5 STAZA ===
  noStroke();
  textSize(28);
  fill(255);
  text("Odabir staze:", width/2, 340);
  
  // **RED 1 - 3 staze**
  // Staza 1 - Šuma
  drawTrackButton(width/2 - 155, 370, 1, "cesta_suma.png");
  
  // Staza 2 - More
  drawTrackButton(width/2 - 20, 370, 2, "cesta_more.png");
  
  // Staza 3 - Pustinja
  drawTrackButton(width/2 + 95, 370, 3, "cesta_pustinja.png");
  
  // **RED 2 - 2 staze (centrirane)**
  // Staza 4 - Cvijeće
  drawTrackButton(width/2 - 90, 470, 4, "cesta_cvijece.png");
  
  // Staza 5 - Dinosauri
  drawTrackButton(width/2 + 35, 470, 5, "cesta_dinosauri.png");
    
    // === ZVUK ON/OFF ===
    noStroke();

    fill(musicOn ? color(0, 200, 0) : color(200, 0, 0));
    rect(width/2 - 40, 580, 80, 80, 20);
    
    PImage soundIcon;
    if (musicOn) {
      soundIcon = loadImage("sound_on.png");
    } else {
      soundIcon = loadImage("sound_off.png");
    }
    soundIcon.resize(40, 40);
    image(soundIcon, width/2 - 20, 600);
    
    drawBackButton();
    drawExitButton();
  }

  void mousePressed() {
      // Klik na Autic 1
      if (mouseX > width/2 - 130 && mouseX < width/2 - 50 && 
          mouseY > 230 && mouseY < 310) {
        idOdabirAutica = 0;
        brojAutica = 2;
      }
      
      // Klik na Autic 2
      if (mouseX > width/2 + 50 && mouseX < width/2 + 130 && 
          mouseY > 230 && mouseY < 310) {
        idOdabirAutica = 1;
        brojAutica = 2;
      }
      
      // **KLIKOVI NA STAZE - RED 1**
      // Staza 1
      if (mouseX > width/2 - 175 && mouseX < width/2 - 105 && 
          mouseY > 370 && mouseY < 440) {
        selectedTrack = 1;
      }
      // Staza 2
      if (mouseX > width/2 - 50 && mouseX < width/2 + 20 && 
          mouseY > 370 && mouseY < 440) {
        selectedTrack = 2;
      }
      // Staza 3
      if (mouseX > width/2 + 75 && mouseX < width/2 + 145 && 
          mouseY > 370 && mouseY < 440) {
        selectedTrack = 3;
      }
      
      // **KLIKOVI NA STAZE - RED 2**
      // Staza 4
      if (mouseX > width/2 - 90 && mouseX < width/2 - 20 && 
          mouseY > 470 && mouseY < 540) {
        selectedTrack = 4;
      }
      // Staza 5
      if (mouseX > width/2 + 35 && mouseX < width/2 + 105 && 
          mouseY > 470 && mouseY < 540) {
        selectedTrack = 5;
      }
      
      if (mouseX > width/2 - 40 && mouseX < width/2 + 40 && 
        mouseY > 580 && mouseY < 660) {
      musicOn = !musicOn;
      if (musicOn && playGameMusic != null) {
        backgroundMusic.loop();
      } else if (playGameMusic != null) {
        backgroundMusic.stop();
      }
    }
      
      if (overCircleButton(40, height-40, 60)) {
        isSettings = false;
        isHome = true;
      }
      if (overCircleButton(width - 40, 40, 60) == true) {
        exit();
      }
    }
  }
