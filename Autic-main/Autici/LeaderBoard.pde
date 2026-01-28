class LeaderBoard
{
  void drawLeadBoard()
  {

    backgroundImage.resize(550, 750);
    background(backgroundImage);
    
    noStroke();
    fill(101, 67, 33, 200);
    rect(width/2 - 175, 0, 350, 750, 15);

    fill(0);
    textSize(20);
    textAlign(CENTER);
    text("POREDAK", width/2, 50);

    String[] lines;
    lines = loadStrings("leaderboard.txt");

    //sortiranje
    Comparator<String> cmp = new Comparator<String>() {
      public int compare(String s1, String s2) {
        int score1 = Integer.parseInt(s1.split(" ")[0].trim());
        int score2 = Integer.parseInt(s2.split(" ")[0].trim());
        return score2 - score1;
      }
    };
    Arrays.sort(lines, cmp);

    textSize(12);
    /*textAlign(CENTER);
    for (int i = 0; i < lines.length && i <= 15; i++) {
      text((i+1) + ". "  + lines[i], width/2, 100 + i*45);
    }*/
    textAlign(LEFT); // Postavljamo na lijevo poravnanje za stupce

    for (int i = 0; i < lines.length && i < 15; i++) {
      float y = 110 + i * 40; // Početna visina i razmak između redova
      
      // Razbijamo liniju na dijelove
      String[] parts = lines[i].split(" ");
      
      if (parts.length >= 2) {
        String scoreVal = parts[0];
        String nameVal = parts[1];
        // Spajamo ostatak ako datum ima razmake (npr. "24.1.2026. 20:30")
        String dateVal = "";
        for(int j = 2; j < parts.length; j++) dateVal += parts[j] + " ";

        // Definiranje X pozicija stupaca
        int colRank = width/2 - 160;  // Redni broj
        int colScore = width/2 - 125; // Bodovi
        int colName = width/2 - 55;   // Ime
        int colDate = width/2 + 35;   // Datum

        fill(0);
        textSize(14); 
        // Ispis po stupcima
        text((i + 1) + ".", colRank, y);
        text(scoreVal, colScore, y);
        textSize(16);
        text(nameVal, colName, y);
        
        textSize(14); 
        text(dateVal.trim(), colDate, y);
        
        
        //Linija ispod svakog reda za bolju preglednost
        stroke(0, 30);
        line(width/2 - 165, y + 10, width/2 + 165, y + 10);
        noStroke();
      }
    }

    drawBackButton();
    drawExitButton();
  }
  
  void mousePressed()
  {
    if (overCircleButton(40, height-40, 60) == true) //gumb za back
    {
      isHome = true;
      isLeaderBoard = false;
    } else if (overCircleButton(width - 40, 40, 60) == true) {
      exit();
    }
  }
}
