class PlayGame
{
  //za izlazak auta iz ekrana (na dnu ceste)
  boolean carOutOfRoad = false;
  long lastLifeLostTime = 0;
  int lifeLoseInterval = 2000; 
  float outOfRoadRedAlpha = 0; // trenutno alfa crvene boje
  
  // banane
  PImage bananaImg;
  float bananaX, bananaY;
  boolean bananaOnScreen = false;
  long lastBananaTime = 0;
  int bananaInterval = 8000; // svakih 8 sekundi npr.
  boolean isSpinning = false; // Je li auto u fazi rotacije
  long spinStartTime = 0;
  int spinDuration = 400; // Koliko dugo traje cijeli efekt 
  float spinAngle = 0;  
  
  // blato
  PImage mudImg;
  float mudX, mudY;
  boolean mudOnScreen = false;
  long lastMudTime = 0;
  int mudInterval = 5000; // pojavi se svakih 5 sekundi npr.
  int mudSlowDuration = 0; 
  /* boolean isSliding = false;
  long slideStartTime = 0;
  int slideDuration = 200; // koliko dugo traje klizanje
  float slideTargetX = 0; // ciljna X pozicija
  float slideStartX = 0; // početna X pozicija*/
  
  float gameSpeed = 3; //brzina pomicanja

  float bgY1, bgY2; //pozadina

  //prepreke
  long lastObstacleTime = 0;
  int obstacleInterval = 1000;
  int maxObstacles = 8;
  int numOfObstacles = 1;
  int numOfObstaclesOnScreen = 0;
  float[] obstacleCoordinateX = new float[maxObstacles];
  float[] obstacleCoordinateY = new float[maxObstacles];
  float[] obstacleSize = new float[numOfObstaclesOnScreen];

  //autic
  int carCoordinateX, carCoordinateY;
  boolean flagMusic; //za glazbu
  long startTime ;
  PImage carImg, roadImage;
  PImage[] obstacleImages = new PImage[maxObstacles];

  //pomicanje autica
  boolean upPressed = false;
  boolean downPressed = false;
  boolean leftPressed = false;
  boolean rightPressed = false;
  float carSpeed = 5;

  //prvi sudari
  boolean isBlinking = false;
  long blinkStartTime = 0;
  int blinkDuration = 500;
  boolean crashSoundPlayed = false;

  //zadnji sudar
  boolean carCrashed = false;
  float crashSpeedX = 5;
  float crashSpeedY = -5;
  float rotationAngle = 0;
  float rotationSpeed = 5;

  //zivoti
  int numOfLives;
  PImage heart;
  float heartX = random(135, width - 135), heartY = random(-6000, -3000);
  float heartsDisplayXes[] = {width/2 - 50, width/2, width/2 + 50};
  float heartsDisplayY = 20;
  long lastHeartTime = 0;
  long heartInterval = 5000;

  //dragulj
  float bonusX, bonusY;
  long bonusStartTime = -1;
  int bonusDuration = 1000;
  boolean showBonus = false;
  PImage gem;
  float gemX, gemY;
  int bonusAlpha = 255;

  String bonusItem; //heart ili gem



  PlayGame()
  {
    //pocetak igre
    playerName = "player";
    score=0;
  
    //glazba
    flagMusic = true;
  
    //dragulj
    gem = loadImage("gem.png");
    gemX = random(135, width - 135);
    gemY = random(-800, -500);
  
    //zivoti
    numOfLives = 3;
    heart = loadImage("heart.png");
    
    //banane
    bananaImg = loadImage("korabanane.png"); // koristi sliku koju smo ranije spominjali
    bananaImg.resize(30, 30);
    bananaY = -100; // kreni izvan ekrana
    
    //blato
    mudImg = loadImage("blato.png");
    mudImg.resize(50, 50); 
    mudY = -100; 
    
    //pozadina - **PROMIJENI OVU LINIJU**
    if (selectedTrack == 1) {
      roadImage = loadImage("cesta_suma.png");
    } 
    if (selectedTrack == 2) {
      roadImage = loadImage("cesta_more.png");
    } 
    if (selectedTrack == 3) {
      roadImage = loadImage("cesta_pustinja.png");
    }
    if (selectedTrack == 4) {
      roadImage = loadImage("cesta_cvijece.png");
    } 
    if (selectedTrack == 5) {
      roadImage = loadImage("cesta_dinosauri.png");
    } 
    roadImage.resize(width, height);
    bgY1 = 0;
    bgY2 = -height;
  
    for (int i = 0; i < maxObstacles; i++) {
      obstacleImages[i] = loadImage("obstacle0.png");
      //obstacleImages[i].resize(45, 45);
      obstacleImages[i].resize(45, 45);
    }
  
    //autic - **PROMIJENI OVU LINIJU**
    carImg = loadImage("car" + idOdabirAutica + ".png");
    carImg.resize(75, 75);
    carCoordinateX = width/2 - 40;
    carCoordinateY = height - 100;
  }


  //-------------------------------------------------drawPlayGame-------------------------------------------------//
  void drawPlayGame()
  {
    //millis();
    if (flagMusic == true && musicOn == true) {
      flagMusic = false;
      playGameMusic.loop();
    }

    //pozadina (izmjenjivanje dvije slike za efekt beskonacne staze)
    bgY1 += gameSpeed;
    bgY2 += gameSpeed;
    if (bgY1 >= height) {
      bgY1 = -height;
    }
    if (bgY2 >= height) {
      bgY2 = -height;
    }
    
    
    //mislim da je bolje bez
    //background(roadImage);
    
    if (!isSpinning && mudSlowDuration == 0) {
      if (upPressed) {
        carCoordinateY -= carSpeed;
      }
      if (downPressed) {
        carCoordinateY += carSpeed;
      }
      if (leftPressed) {
        carCoordinateX -= carSpeed;
      }
      if (rightPressed) {
        carCoordinateX += carSpeed;
      }
    }
    image(roadImage, 0, bgY1);
    image(roadImage, 0, bgY2);
    
    // efekt crvenog pulsiranja ako auto izlazi s ceste
    if (carOutOfRoad) {
      outOfRoadRedAlpha = 50 + 100 * abs(sin(millis() * 0.005));
      fill(255, 0, 0, outOfRoadRedAlpha);
      noStroke();
      rect(0, 0, width, height);
    } else {
      outOfRoadRedAlpha = 0;
    }
    /*
    // Efekt klizanja nakon blata
  if (isSliding) {
    long elapsed = millis() - slideStartTime;
    if (elapsed < slideDuration) {
      // Interpolacija od početne do ciljne pozicije
      carCoordinateX = (int) map(elapsed, 0, slideDuration, slideStartX, slideTargetX);
      upPressed = downPressed = leftPressed = rightPressed = false; // blokiraj kontrole
    } else {
      isSliding = false;
    }
  }*/

    if (!keyPressed) {
      upPressed = downPressed = leftPressed = rightPressed = false;
    }

    if (!carCrashed) {
      carCoordinateX = constrain(carCoordinateX, 100, width - 180); //sirina ceste sa strane je 150?
      //ograniceno samo da ne može gore izvan ekrana auto:
      carCoordinateY = max(carCoordinateY, 75);    
      //carCoordinateY = constrain(carCoordinateY, 75, height - 75);
    }
    
    
    // provjera je li auto izletio dolje
    if (carCoordinateY > height) {
    
      // ako je TEK sada izletio, pokreni timer
      if (!carOutOfRoad) {
        lastLifeLostTime = millis();
      }
    
      carOutOfRoad = true;
    
      // gubi život tek nakon 2 sekunde
      if (millis() - lastLifeLostTime > lifeLoseInterval) {
        numOfLives--;
        lastLifeLostTime = millis(); // reset za sljedeće 2 sekunde
        
        if (musicOn)
          outSound.play();
    
        // blink efekt
        isBlinking = true;
        blinkStartTime = millis();
    
        // ako nema više života → crash
        if (numOfLives <= 0) {
          carCrashed = true;
        }
      }
    
    } else {
      // ako se vratio na cestu → reset timer
      carOutOfRoad = false;
      lastLifeLostTime = 0;
    }

    //efekt za sudar, izlijetanje s ceste i bananu
    if (isSpinning) {
      long elapsed = millis() - spinStartTime;
      if (elapsed < spinDuration) {
        spinAngle = map(elapsed, 0, spinDuration, 0, 360);
        pushMatrix();
        translate(carCoordinateX + 37.5, carCoordinateY + 37.5);
        rotate(radians(spinAngle));
        image(carImg, -37.5, -37.5);
        popMatrix();
        upPressed = downPressed = leftPressed = rightPressed = false;
      } else {
        isSpinning = false;
      }
    }else if (isBlinking) {
      if ((millis() - blinkStartTime) / 100 % 2 != 0) {
        image(carImg, carCoordinateX, carCoordinateY);
      }
      if (millis() - blinkStartTime > blinkDuration) {
        isBlinking = false; 
      }
    } else if (!carCrashed) {
      image(carImg, carCoordinateX, carCoordinateY);
    }

    if(mudSlowDuration > 0){
      carCoordinateY += carSpeed / 2;
      mudSlowDuration--;
    }

    //PREPREKE, DRAGULJI, ZIVOTI - koordinate i kretanje te provjera je li se autic sudario/pokupio ih
    //prepreke
    drawAndCheckObstacles();
    drawAndCheckGems();
    drawAndCheckBananas();
    drawAndCheckMud();
    drawAndCheckHearts();
    
    //efekt za skupljeni bonus
    drawBonus();

    //zadnji sudar - obrada----------------------------------------------------------------
    if (carCrashed) {
      playGameMusic.stop();
      if (!crashSoundPlayed && musicOn) {
        car_crash.play();
        crashSoundPlayed = true;
      }

      //Translacija i rotacija - odlijetanje autica
      pushMatrix();
      translate(carCoordinateX + 75 / 2, carCoordinateY + 75 / 2); // Premjesti na centar auta
      rotate(radians(rotationAngle)); // Rotiraj
      image(carImg, -75 / 2, -75 / 2); // Nacrtaj auto s rotacijom
      popMatrix();

      if (gameSpeed > 0)
        gameSpeed-=0.05;


      // Ažuriraj poziciju i rotaciju
      carCoordinateX += crashSpeedX;
      carCoordinateY += crashSpeedY;
      rotationAngle += rotationSpeed;

      // Zaustavljanje igre kada auto izađe s ekrana
      if (carCoordinateY > height || carCoordinateX > width || carCoordinateX < 0) {
        isPlayGame = false;
        isGameOver = true;
        gameOver = new GameOver();
      }
    }


    // bodovi - prikaz
    fill(0);
    textSize(20);
    text("Score: " + round(score), 70, 30);


    score++;

    //GUMB za povratak na home i exit
    drawBackButton();
    drawExitButton();
  }

  //-------------------------------------------------drawAndCheckObstacles-------------------------------------------------//
  void drawAndCheckObstacles()
  {


    if (numOfObstaclesOnScreen == 2*maxObstacles) {
      numOfObstaclesOnScreen = maxObstacles;
    }
    if (millis() - lastObstacleTime > obstacleInterval) {
      int n = numOfObstaclesOnScreen % maxObstacles;

      obstacleCoordinateX[n] = random(135, width - 135); // ostaviti uvijek mjesta za prolaz autica, staviti ogranicenja na generiranje prepreka, ne smije biti prazne pozadine odjednom jer se sve izgeneriraju
      obstacleCoordinateY[n] = -5;
      lastObstacleTime = millis();
      obstacleInterval = int(random(500, 1500));

      numOfObstaclesOnScreen++;
      if (gameSpeed <= 15)
        gameSpeed += 0.05;
        
      if (carSpeed <= 12)
        carSpeed += 0.05;
    }

    for (int i = 0; i < min(numOfObstaclesOnScreen, maxObstacles); i++) {
      image(obstacleImages[i], obstacleCoordinateX[i], obstacleCoordinateY[i], 45, 45);
      obstacleCoordinateY[i] += gameSpeed;
      //JE LI BIO SUDAR?
      if (dist(carCoordinateX + 75/2, carCoordinateY +75/2, obstacleCoordinateX[i]+45/2, obstacleCoordinateY[i]+45/2)<sqrt(sq(45)+sq(45))/2 + 15) {  //dodir dviju kruznica - modificiran s obzirom koliko blizinu autica dopustamo
        numOfLives--;
        obstacleCoordinateY[i] += height;
        if (numOfLives > 0) { //obrada prvih sudara
          if (musicOn)
            boom.play();
          if (!isBlinking) {
            isBlinking = true;
            blinkStartTime = millis();
          }
        } else if (numOfLives == 0) { //zadnji sudar
          carCrashed = true;
        }
      }
    }

    //povecanje broja prepreka kako igra prolazi
    if (score >= 2500 && score < 3200) {
      obstacleInterval = 470;
    } else if (score >= 3200 && score < 8000) {
      obstacleInterval = 400;
    } else if (score >= 8000)
      obstacleInterval = 300;
  }





  //-------------------------------------------------drawAndCheckGems-------------------------------------------------//
  void drawAndCheckGems() {
    image(gem, gemX, gemY, 23, 25);
    gemY += gameSpeed;

    //JE LI DRAGULJ SKUPLJEN
    if (dist(carCoordinateX + 75/2, carCoordinateY +75/2, gemX + 25 / 2, gemY + 25 / 2) < sqrt(sq(25)+sq(25))/2+30) {
      if (musicOn)
        gemSound.play();
      score += 50;
      bonusX = gemX;
      bonusY = gemY;
      bonusStartTime = millis();
      showBonus = true;
      bonusItem = "gem";

      gemX = random(135, width - 135);
      gemY = random(-2000, -300); //vrati ga prije pocetka
    }
    if (gemY > height+20) {
      gemY = random(-2000, -300); //vrati ga prije pocetka
    }
  }


  //-------------------------------------------------drawAndCheckBananas----------------------------------------------------//
  void drawAndCheckBananas() {
    // Ako banana nije na ekranu, provjeri je li vrijeme za novu
    if (!bananaOnScreen && millis() - lastBananaTime > bananaInterval) {
      bananaX = random(135, width - 180);
      bananaY = -50;
      bananaOnScreen = true;
      lastBananaTime = millis();
    }
  
    if (bananaOnScreen) {
      image(bananaImg, bananaX, bananaY);
      bananaY += gameSpeed; // kreće se brzinom ceste
  
      if (!isSpinning && dist(carCoordinateX + 37, carCoordinateY + 37, bananaX + 20, bananaY + 20) < 40) {
        bananaOnScreen = false;
        if (musicOn) bananaSound.play(); // zvuk

        // započni rotaciju auta
        isSpinning = true;
        spinStartTime = millis();
        spinAngle = 0; 
       }
      
      if (bananaY > height) {
        bananaOnScreen = false;
      }
        // Možeš dodati i zvuk ovdje ako ga imaš
    }
    
    if (score > 7000) {
      spinDuration = 100;
      //slideDuration = 150;
    } else if (score > 3500 && score <= 7000) {
      spinDuration = 200;
      //slideDuration = 180;
    } 
  }
  
  //-------------------------------------------------drawAndCheckMud----------------------------------------------------//
  /*void drawAndCheckMud() {
      // Ako blato nije na ekranu, provjeri je li vrijeme za novo
      if (!mudOnScreen && millis() - lastMudTime > mudInterval) {
          mudX = random(135, width - 180); // ostavi prostora za auto
          mudY = -50;
          mudOnScreen = true;
          lastMudTime = millis();
      }
  
      if (mudOnScreen) {
          image(mudImg, mudX, mudY);
          mudY += gameSpeed; // pomiče se cestom
  
          if (!isSliding && dist(carCoordinateX + 35.5, carCoordinateY + 35.5, mudX + 20, mudY + 20) < 35.5 + 20) {
            mudOnScreen = false; // ukloni blato nakon sudara
            
            // **KLIZANJE**
            isSliding = true;
            slideStartTime = millis();
            slideStartX = carCoordinateX;
            float slideDirection = random(1) < 0.5 ? -1 : 1; // random lijevo ili desno
            slideTargetX = carCoordinateX + slideDirection * random(30, 80); // minimalno 20, maksimalno 80
            slideTargetX = constrain(slideTargetX, 100, width - 180); // ostani na cesti
            
            if (musicOn) mudSound.play();
        }
  
        // ako izađe s ekrana
        if (mudY > height) {
            mudOnScreen = false;
        }
     }
  }*/
  void drawAndCheckMud() {
      // Ako blato nije na ekranu, provjeri je li vrijeme za novo
      if (!mudOnScreen && millis() - lastMudTime > mudInterval) {
          mudX = random(135, width - 180); // ostavi prostora za auto
          mudY = -50;
          mudOnScreen = true;
          lastMudTime = millis();
      }
  
      if (mudOnScreen) {
          image(mudImg, mudX, mudY);
          mudY += gameSpeed; // pomiče se cestom
  
          // provjera sudara s autom
          if (dist(carCoordinateX + 37.5, carCoordinateY + 37.5, mudX + 25, mudY + 25) < 37.5 + 25) {
              mudOnScreen = false; // ukloni blato nakon sudara
              if (musicOn) mudSound.play();
              mudSlowDuration = 60;
              if (score > 7000) {
                mudSlowDuration = 25;
              } else if (score > 3500 && score <= 7000) {
                mudSlowDuration = 40;
              } 
          }
          
          if (mudY > height) {
              mudOnScreen = false;
          }
      }
  }
  //-------------------------------------------------drawAndCheckHearts----------------------------------------------------//
  void drawAndCheckHearts() {
    if (numOfLives < 3) {
      image(heart, heartX, heartY, 22, 20);
      heartY += 3;
    }
    
    // Prikaz života gore
    for (int i = 0; i < numOfLives; i++) {
      image(heart, heartsDisplayXes[i], heartsDisplayY, 45, 40);
    }

    if (numOfLives < 3) {
      if (dist(carCoordinateX + 75/2, carCoordinateY +75/2, heartX + 25 / 2, heartY + 25 / 2) < sqrt(sq(25)+sq(25))/2+15) {
        if (musicOn)
          heartSound.play();
  
        bonusX = heartX;
        bonusY = heartY;
        bonusStartTime = millis();
        showBonus = true;
        bonusItem = "heart";
        heartY += height+50;
        numOfLives++;
      }
    }
  
    // Interval za pojavljivanje
    if (score > 7000) {
      heartInterval = 5000;
    } else if (score > 3500 && score <= 7000) {
      heartInterval = 7000;
    } else {
      heartInterval = 10000;
    }
  
    if (numOfLives < 3 && millis() - lastHeartTime > heartInterval && heartY > height + 50) {
      heartX = random(135, width - 135);
      if (score > 7000) {
        heartY = random(-1000, -20);
      } else if (score > 3500 && score <= 7000) {
        heartY = random(-1000, -20);
      } else if (score <= 3500) {
        heartY = random(-1000, -20);
      }
      lastHeartTime = millis();
    }
  }




  //drawBonus----------------------------------------------------------------------------------------
  //ispis teksta na ekranu za skupljeni bonus
  void drawBonus() {
    if (showBonus) {
      long currentTime = millis();
      float elapsedTime = currentTime - bonusStartTime;
      if (elapsedTime < bonusDuration) {
        bonusAlpha = int(map(elapsedTime, 0, bonusDuration, 255, 0));
        // Zelena boja
        textSize(24);
        textAlign(CENTER);
        if (bonusItem == "gem") {
          fill(0, 255, 0, bonusAlpha);
          text("+50", bonusX, bonusY);
        } else if (bonusItem == "heart") {
          fill(255, 0, 0, bonusAlpha);
          text("+1", bonusX, bonusY);
        }
      } else {
        showBonus = false; // Sakrij tekst nakon vremena prikaza
      }
    }
  }





  //-------------------------------------------------keyPressed-------------------------------------------------//
  //kretanje autica gore, dolje, lijevo i desno na pritisak tipki
  void keyPressed() {
    if (keyCode == UP) {
      upPressed = true;
      downPressed = false;
    }
    if (keyCode == DOWN) {
      downPressed = true;
      upPressed = false;
    }
    if (keyCode == LEFT) {
      leftPressed = true;
      rightPressed = false;
    }
    if (keyCode == RIGHT) {
      rightPressed = true;
      leftPressed = false;
    }
  }


  void mousePressed()
  {
    if (overCircleButton(40, height - 40, 60) == true) //gumb za back
    {
      playGameMusic.stop();
      
      if (musicOn && backgroundMusic != null) {
        backgroundMusic.loop();
      }
      
      isPlayGame = false;
      playGame = new PlayGame();
      isHome = true;
      home = new Home();
    } else if (overCircleButton(width - 40, 40, 60) == true) {
      exit();
    }
  }
}
