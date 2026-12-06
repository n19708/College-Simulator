PImage dormBuilding;
PImage trueLibrary;
PImage classroomUniCenter;
PImage theRac;
PImage umbcLogo;

//inside buildings
PImage dormInside;
PImage libInside;
PImage tgInside;
PImage racInside;
PImage ucInside;
PImage classInside;

boolean TG = true;
boolean classroom = false;
boolean RAC = false;
boolean dorm = false;

//checking if enters building
boolean enterTG = false;
boolean enterLib = false;
boolean enterDorm = false;
boolean enterUC = false;
boolean enterRac = false;
boolean enterClass= false;

int currentCharacter = 0;

int page = 3;

boolean page1 = false;
boolean page2 = false;
boolean page3 = false;
boolean page4 = false;

PImage char1;
PImage char2;
PImage char3;
float charX = 100;
float charY = 600;
float delta = 10;

boolean startButtonPressed = false;
boolean getStartedButtonPressed = false;
boolean beginButtonPressed = false;
boolean startGame = false;

//true grits
String[] tgChoices1 = {"Eat chicken tenders\n & fries", "Eat ice cream", "Eat only desert", "Buy ramen from\n the market",};
String[] tgChoices2 = {"Eat a nutritious meal", "Eat veggies",  "Eat a salad", "Meet up with friends\n for a meal", "Eat fruit"};
String[] tgChoices3 = {"Get snacks from\n the market", "Eat pizza", "Drink coffee"};
String tgChoice1 = "";
String tgChoice2 = "";
String tgChoice3 = "";
int tgRand1;
int tgRand2;
int tgRand3;
boolean tgChoicesRandomized = false;

//library
String[] libraryChoiceOptions1 = {"Go to Einstein Bros. \nBagels and get no\n work done", "Go People Watching", "Socialize"};
String[] libraryChoiceOptions2 = {"Look at \nRandom Books", "Study on a\nQuiet Floor", "Study", "Finish Homework", "Go to Tutoring"};
String[] libraryChoiceOptions3 = {"Sit and do \nnothing", "Listen to Music on\n a Quiet Floor", "Socialize on a\nQuiet Floor", "Walk Around"};
String libChoice1 = "";
String libChoice2 = "";
String libChoice3 = "";
int libRand1;
int libRand2;
int libRand3;
boolean showTextBox = false;
boolean showLibText = false;
boolean libChoicesRandomized = false;

//dorm
String[] dormChoices1 = {"Watch Netflix", "Take a nap", "Watch YouTube"};
String[] dormChoices2 = {"Study", "Do homework", "Do work to \nget ahead in \nyour classes", "Check your grades", "Sleep", "Shower"};
String[] dormChoices3 = {"Hangout with your \nroommate", "Eat snacks", "Have friends over"};
String dormChoice1 = "";
String dormChoice2 = "";
String dormChoice3 = "";
int dormRand1;
int dormRand2;
int dormRand3;
boolean dormChoicesRandomized = false;

//classroom
String[] classroomChoices1 = {"Go on your phone", "Ask a friend to \ncopy their notes", "Play games on \nyour computer","Doodle"};
String[] classroomChoices2 = {"Pay attention and \ntake notes", "Raise your hand \nand participate", "Participate in \ngroup work", "Go to office hours \nwhen class is over", "Ask your professor questions"};
String[] classroomChoices3 = {"Leave class", "Don't participate \nin group work", "Talk with a friend \nduring the lecture"};
String classChoice1 = "";
String classChoice2 = "";
String classChoice3 = "";
int classRand1;
int classRand2;
int classRand3;
boolean classChoicesRandomized = false;

//uni center
String[] uniCenterChoices1 = {"Get a wrap \nfrom Chik-fil-a", "Get a salad \nfrom Chik-fil-a", "Get a sandwich \nfrom Chik-fil-a", "Get a milkshake \nfrom Chik-fil-a"};
String[] uniCenterChoices2 = {"Meet friends \nto do work", "Fall asleep at a table", "Do homework", "Talk to \nrandom people"}; 
String[] uniCenterChoices3 = {"Get a sandwich \nfrom Starbucks", "Get a frappuccino \nfrom Starbucks", "Get a coffee \nfrom Starbucks", "Get a cakepop \nfrom Starbucks"};
String ucChoice1 = "";
String ucChoice2 = "";
String ucChoice3 = "";
int ucRand1;
int ucRand2;
int ucRand3;
boolean ucChoicesRandomized = false;

//rac
String[] racChoices1 = {"Fail your PR", "Get dunked on"};
String[] racChoices2 = {"Attend a fitness class", "Play Volleyball", "Play Basketball", "Use the treadmill"};
String[] racChoices3 = {"Walk on the treadmill,\n but fall off", "Curl dumbbells, \nbut drop it on\n your foot"};
String racChoice1 = "";
String racChoice2 = "";
String racChoice3 = "";
int racRand1;
int racRand2;
int racRand3;
boolean racChoicesRandomized = false;

//stats bar
PImage healthBar;
PImage lowHealthBar;
PImage emptyHealthBar;
boolean displayHealthBar = true;
boolean displayLowHealthBar = false;
boolean displayEmptyHealthBar = false;

PImage happinessBar;
PImage lowHappinessBar;
PImage emptyHappinessBar;
boolean displayHappinessBar = true;
boolean displayLowHappinessBar = false;
boolean displayEmptyHappinessBar = false;

PImage intelligenceBar;
PImage lowIntelligenceBar;
PImage emptyIntelligenceBar;
boolean displayIntelligenceBar = true;
boolean displayLowIntelligenceBar = false;
boolean displayEmptyIntelligenceBar2 = false;

PImage interpersonalBar;
PImage lowInterpersonalBar;
PImage emptyInterpersonalBar;
boolean displayInterpersonalBar = true;
boolean displayLowInterpersonalBar = false;
boolean displayEmptyInterpersonalBar = false;

int healthBarsWidth = 43;
int happinessBarsWidth = 43;
int intelligenceBarsWidth = 36;
int interpersonalBarsWidth = 50;
int statusBarsX = 10;

//time
int hour = 0;
int day = 1;

//End screens
PImage sadChar;
PImage happyChar;
PImage sadChar2;
PImage happyChar2;
PImage sadChar3;
PImage happyChar3;

void setup(){
  size(1400, 800);
  dormBuilding = loadImage("dormRoomBuilding.png");
  trueLibrary = loadImage("trueLibrary.png");
  classroomUniCenter = loadImage("classroomUniCenter.png");
  theRac = loadImage("theRac.png");
  
  dormInside = loadImage("dormInside.jpg"); //https://www.internhousinghub.com/sites/default/files/styles/slick_media/public/2021-06/HillsideApartments.jpg?itok=1rOCZrMJ
  tgInside = loadImage("tgInside.jpeg");
  classInside = loadImage("classInside.jpg"); //https://th.bing.com/th/id/OIP.PMCkuiQAPDdoW0WHQips4wHaE9?rs=1&pid=ImgDetMain
  racInside = loadImage("racInside.jpeg"); //https://umbc.edu/wp-content/uploads/2022/04/Sasaki_UMBC-RAC_MTA-photo-23-1200x800.jpeg
  ucInside = loadImage("ucInside.jpg"); //https://furniture.artwoodstonestudio.com/images/Furniture/starbacks_UMBC1.jpg
  libInside = loadImage("libInside.jpeg");
  
  char1 = loadImage("char1.png");
  char2 = loadImage("char2.png");
  char3 = loadImage("char3.png");
  umbcLogo = loadImage("umbcLogo.png");
  
  interpersonalBar = loadImage("interpersonalBar.png");
  lowInterpersonalBar = loadImage("lowInterpersonalBar.png");
  emptyInterpersonalBar = loadImage("emptyInterpersonalBar.png");
  
  intelligenceBar = loadImage("intelligenceBar.png");
  lowIntelligenceBar = loadImage("lowIntelligenceBar.png");
  emptyIntelligenceBar = loadImage("emptyIntelligenceBar.png");
  
  happinessBar = loadImage("happinessBar.png");
  lowHappinessBar = loadImage("lowHappinessBar.png");
  emptyHappinessBar = loadImage("emptyHappinessBar.png");
  
  healthBar = loadImage("healthBar.png");
  lowHealthBar = loadImage("lowHealthBar.png");
  emptyHealthBar = loadImage("emptyHealthBar.png");
  
  sadChar = loadImage("sadChar.png");
  happyChar = loadImage("happyChar.png");
  sadChar2 = loadImage("sadChar2.png");
  happyChar2 = loadImage("happyChar2.png");
  sadChar3 = loadImage("sadChar3.png");
  happyChar3 = loadImage("happyChar3.png");

}


void draw(){
  if(!startButtonPressed)
    startScreen();
  else if(!getStartedButtonPressed)
    instructions();
  else if(!beginButtonPressed)
    chooseCharacter();
  else{    
    if (TG) {
    image(trueLibrary, 0, 0, 1400, 800);
    updateStatusBarColor();
    loadPlayerStats();
    fillStatusBars();
  } else if (classroom) {
    image(classroomUniCenter, 0, 0, 1400, 800);
    updateStatusBarColor();
    loadPlayerStats();
    fillStatusBars();
  } else if (RAC) {
    image(theRac, 0, 0, 1400, 800);
    updateStatusBarColor();
    loadPlayerStats();
    fillStatusBars();
  } else if (dorm) {
    image(dormBuilding, 0, 0, 1400, 800);
    updateStatusBarColor();
    loadPlayerStats();
    fillStatusBars();
  }
    
  
    if(currentCharacter == 1)
      image(char1, charX, charY, 100, 100);
    else if(currentCharacter == 2)
      image(char2, charX, charY, 100, 100);
    else
      image(char3, charX, charY, 100, 100);
  }
 
 
  insideTG();
  insideLib();
  insideUC();
  insideClass();
  insideDorm();
  insideRac(); 
  
  increaseNumberOfDays();
  endScreenDrawings();
}

void keyPressed(){
  if(key=='w')
    charY -= delta;
  if(key=='s')
    charY += delta;
  if(key=='a')
    charX -= delta;
  if(key=='d')
    charX += delta;
    
  if (key == '1') {
    currentCharacter = 1; // Set the character to character 1 when '1' is pressed
  } else if (key == '2') {
    currentCharacter = 2; // Set the character to character 2 when '2' is pressed
  } else if (key == '3') {
    currentCharacter = 3; // Set the character to character 3 when '3' is pressed
  }
  
  if (charX < 0 && classroom) {
    // Transition from classroomUniCenter to theRac
    page = 1;
    RAC = true;
    classroom = false;
    charX = width - delta;
  } else if (charX < 0 && TG) {
    // Transition from Library to UniCenter
    page = 2;
    TG = false;
    classroom = true;
    charX = width - delta;
  } else if (charX > width && classroom) {
    // transition from classroomUniCenter to TrueLibrary
    page = 3;
    TG = true;
    classroom = false;
    charX = delta;
  } else if (charX > width && RAC) {
    // transition from Rac to classroom
    page = 2;
    RAC = false;
    classroom = true;
    charX = delta;
    // transition from truegrits to dorm
  } else if (charX > width && TG) {
    page = 4;
    TG = false;
    dorm = true;
    classroom = false;
    charX = delta;
    //transition from dorm to true frits
  }
  else if (charX < 0 && dorm) {
    page = 3;
    dorm = false;
    TG = true;
    charX = width;
    
  }
  
  //end screen keypress
  if (key == 'n') {
    TG = false;
    classroom = false;
    RAC = false;
    dorm = false;
    endScreenGood();
  }

  if (key == 'm') {
    TG = false;
    classroom = false;
    RAC = false;
    dorm = false;
    endScreenBad();
  }
}

void startScreen(){
  background(227,224,57);
  image(umbcLogo, 560, height-600, 250,350);
  
  fill(0);
  stroke(199,197,80);
  strokeWeight(10);
  rect(590,600,200,100,28);
  
  rect(330,30,700,100,28);
  
  fill(255);
  textSize(65);
  text("Start", 620,670);
  
  textSize(50);
  text("Don't Die the First Week Please!", 356,100);

}

void instructions() {
  background(0);
  
  //draw gold outline around box
  stroke(255, 215, 0); 
  strokeWeight(5);
  noFill();
  
  //draws the box with the gold outline
  //rectMode(CENTER);
  rect(400, 160, 600, 500,28);
  
  textAlign(CENTER, CENTER);
  textSize(20);
  fill(255);
  text("Instructions: ", width / 2, height / 2  - 200);
  text("1. This game is a simulation of life at UMBC. ", width / 2, height / 2  - 160);
  text("2. You are a freshman student who will be attending ", width / 2, height / 2  - 130);
  text("their first semester. In this simulation, you will be ", width / 2, height / 2  - 100);
  text("traveling around campus while being prompted with different choices.", width / 2, height / 2  - 70);
  text("Each choice you make will impact your statistics that will", width / 2, height / 2  - 40);
  text("be displayed in the top right corner throughout the game.", width / 2, height / 2  - 10);
  text(" Your goal is to fill up the 4 bars as high as possible", width / 2, height / 2 + 20); 
  text("3. If your stats are good, then you will 'pass' the semester", width / 2, height / 2 + 50); 
  text("If they are bad, then you will 'fail' the semester", width / 2, height / 2 + 80); 
  
  
  //UMBC Logo in the top right corner
  float logoX = 1000;
  float logoY = 30;
  image(umbcLogo, logoX, logoY, 100, 150);

  fill(0);
  rect(640, height - 60, 120, 40, 10);
  fill(255);
  text("Get Started", width / 2, height - 40);
}

void chooseCharacter(){
  background(255); // Set the background to white

  //Box to display character models and scehdule 
  fill(200); 
  rect(200, 100, 300, 400,28); 
  fill(200); 
  rect(900, 100, 300, 400,28); 
  fill(0); // Set text color to black
  textSize(24); 
  textAlign(CENTER, CENTER);
  text("Choose Your Character", 350, 70);
  text("Press 1, 2, or 3 to change your character", 350, 550);
  
  image(char1, 190,100,330,400);
  // Display the current character model based on the 'currentCharacter' value
    if (currentCharacter == 1) {
    image(char1, 190, 100, 330, 400); //These are commented out for now due to the fact that it bugs the code with no model
  } else if (currentCharacter == 2) {
    image(char2, 200, 100, 280, 400); //These are commented out for now due to the fact that it bugs the code with no model
  } else if (currentCharacter == 3) {
    image(char3, 150, 80, 420, 420); //These are commented out for now due to the fact that it bugs the code with no model
  }
  
  text("Schedule", 1050, 70); 
  //schedule text
  text("M/W 2:30-3:45 : Math\nFine Arts 215", 1050,150);
  text("M/W 5:30-6:45 : FYE\nSondhiem 415", 1050,250);
  text("T/Th 11:30-12:45 : Computing\nEngineering 231",1050,350);
  text("T/Th 2:00-3:15 : Spanish\nILSB 111", 1050,450);
  
  //button begin
  fill(200);
  stroke(255, 215, 0); 
  strokeWeight(5);
  rect(625,650,200,75,28);
  
  fill(0);
  textSize(40);
  text("Begin!",720,685);
  
}

void insideTG(){
  if(page == 3){
    if(charX >= 1110 && charX <= 1130 && charY > 250 && charY < 270){
    enterTG = true;
    
    image(tgInside, 0, 0, 1400, 800);
    //buttons
    fill(255);
    stroke(0);
    strokeWeight(5);
    rect(100, 600, 200, 100);
    rect(600, 600, 200, 100);
    rect(1100, 600, 200, 100);
    
    if(!tgChoicesRandomized){    
      tgChoice();
      tgChoicesRandomized = true;
    }
    
    //display text
    fill(0);
    textSize(20);
    textAlign(CENTER, CENTER);
    text(tgChoice1, 190, 640);
    text(tgChoice2, 690, 640);
    text(tgChoice3, 1190, 640);
    rect(220, 520, 950, 60);
    textSize(40);
    fill(255);
    text("You have entered True Grits, what would you like to do?", 700, 550);
    
    updateStatusBarColor();
    loadPlayerStats();
    fillStatusBars();
    
    }
    enterTG = false;
  }
}

void tgChoice() {
  tgRand1 = int(random(tgChoices1.length));
  tgRand2 = int(random(tgChoices2.length));
  tgRand3 = int(random(tgChoices3.length));
  
  tgChoice1 = tgChoices1[tgRand1];
  tgChoice2 = tgChoices2[tgRand2];
  tgChoice3 = tgChoices3[tgRand3];
}

void insideLib(){
  if(page==3){
    if(charX >= 230 && charX <= 370 && charY >= 310 && charY <= 320){
      enterLib = true;
      image(libInside, 0, 0, 1400, 800);
      //buttons
      fill(255);
      stroke(0);
      strokeWeight(5);
      rect(100, 600, 200, 100);
      rect(600, 600, 200, 100);
      rect(1100, 600, 200, 100);
      
      if(!libChoicesRandomized){
      libraryChoices();
      libChoicesRandomized = true;
      }
    
      //display text
      fill(0);
      textSize(20);
      textAlign(CENTER, CENTER);
      text(libChoice1, 190, 640);
      text(libChoice2, 690, 640);
      text(libChoice3, 1190, 640);
      rect(220, 520, 950, 60);
      textSize(40);
      fill(255);
      text("You have entered the Library, what would you like to do?", 700, 550);
      
      updateStatusBarColor();
      loadPlayerStats();
      fillStatusBars();
    }
    enterLib = false;
  }
}

void libraryChoices() {
  libRand1 = int(random(libraryChoiceOptions1.length));
  libRand2 = int(random(libraryChoiceOptions2.length));
  libRand3 = int(random(libraryChoiceOptions3.length));

  libChoice1 = libraryChoiceOptions1[libRand1];
  libChoice2 = libraryChoiceOptions2[libRand2];
  libChoice3 = libraryChoiceOptions3[libRand3];
}

void insideUC() {
  if(page == 2){
    if(charX >= 120 && charX <= 230 && charY >= 510 && charY <= 560){
      enterUC = true;
      image(ucInside, 0, 0, 1400, 800);
      //buttons
      fill(255);
      stroke(0);
      strokeWeight(5);
      rect(100, 600, 200, 100);
      rect(600, 600, 200, 100);
      rect(1100, 600, 200, 100);
      
      if(!ucChoicesRandomized){    
        ucChoice();
        ucChoicesRandomized = true;
    }
    
    //display text
      fill(0);
      textSize(20);
      textAlign(CENTER, CENTER);
      text(ucChoice1, 190, 640);
      text(ucChoice2, 690, 640);
      text(ucChoice3, 1190, 640);
      rect(100, 520, 1180, 60);
      textSize(40);
      fill(255);
      text("You have entered the University Center, what would you like to do?", 690, 550);
      
      updateStatusBarColor();
      loadPlayerStats();
      fillStatusBars();
    }
    enterUC = false;
  }
  
  
}

void ucChoice() {
  ucRand1 = int(random(uniCenterChoices1.length));
  ucRand2 = int(random(uniCenterChoices2.length));
  ucRand3 = int(random(uniCenterChoices3.length));
  
  ucChoice1 = uniCenterChoices1[ucRand1];
  ucChoice2 = uniCenterChoices2[ucRand2];
  ucChoice3 = uniCenterChoices3[ucRand3];
}

void insideClass() {
  if(page == 2){
    if(charX >= 940 && charX <= 1130 && charY >= 420 && charY <= 510){
      enterClass = true;
      image(classInside, 0, 0, 1400, 800);
      //buttons
      fill(255);
      stroke(0);
      strokeWeight(5);
      rect(100, 600, 200, 100);
      rect(600, 600, 200, 100);
      rect(1100, 600, 200, 100);
      
      if(!classChoicesRandomized){    
        classChoice();
        classChoicesRandomized = true;
    }
    
    //display text
      fill(0);
      textSize(18);
      textAlign(CENTER, CENTER);
      text(classChoice1, 190, 640);
      text(classChoice2, 690, 640);
      text(classChoice3, 1190, 640);
      rect(20, 520, 1360, 60);
      textSize(40);
      fill(255);
      text("You have entered the Engineering Building for class, what would you like to do?", 690, 550);
      
      updateStatusBarColor();
      loadPlayerStats();
      fillStatusBars();
    }
    enterClass = false;
  }
  
  
}

void classChoice() {
  classRand1 = int(random(classroomChoices1.length));
  classRand2 = int(random(classroomChoices2.length));
  classRand3 = int(random(classroomChoices3.length));
  
  classChoice1 = classroomChoices1[classRand1];
  classChoice2 = classroomChoices2[classRand2];
  classChoice3 = classroomChoices3[classRand3];
}

void insideDorm() {
  if(page == 4){
    if(charX >= 520 && charX <= 850 && charY >= 220 && charY <= 260){
      enterDorm = true;
      image(dormInside, 0, 0, 1400, 800);
      //buttons
      fill(255);
      stroke(0);
      strokeWeight(5);
      rect(100, 600, 200, 100);
      rect(600, 600, 200, 100);
      rect(1100, 600, 200, 100);
      
      if(!dormChoicesRandomized){    
        dormChoice();
        dormChoicesRandomized = true;
    }
    
    //display text
      fill(0);
      textSize(20);
      textAlign(CENTER, CENTER);
      text(dormChoice1, 190, 640);
      text(dormChoice2, 690, 640);
      text(dormChoice3, 1190, 640);
      rect(170, 520, 1060, 60);
      textSize(40);
      fill(255);
      text("You have entered your Dorm Room, what would you like to do?", 700, 550);
      
      updateStatusBarColor();
      loadPlayerStats();
      fillStatusBars();
    }
    enterDorm = false;
  
  }
}

void dormChoice() {
  dormRand1 = int(random(dormChoices1.length));
  dormRand2 = int(random(dormChoices2.length));
  dormRand3 = int(random(dormChoices3.length));
  
  dormChoice1 = dormChoices1[dormRand1];
  dormChoice2 = dormChoices2[dormRand2];
  dormChoice3 = dormChoices3[dormRand3];
}


void insideRac() {
  if(page == 1){
    if(charX >= 510 && charX <= 1160 && charY >= 440 && charY <= 480){
      enterRac = true;
      image(racInside, 0, 0, 1400, 800);
      //buttons
      fill(255);
      stroke(0);
      strokeWeight(5);
      rect(100, 600, 200, 100);
      rect(600, 600, 200, 100);
      rect(1100, 600, 200, 100);
      
      if(!racChoicesRandomized){    
        racChoice();
        racChoicesRandomized = true;
    }
   
    //display text
      fill(0);
      textSize(18);
      textAlign(CENTER, CENTER);
      text(racChoice1, 190, 640);
      text(racChoice2, 690, 640);
      text(racChoice3, 1190, 640);
      rect(220, 520, 950, 60);
      textSize(40);
      fill(255);
      text("You have entered the RAC, what would you like to do?", 700, 550);
      
      updateStatusBarColor();
      loadPlayerStats();
      fillStatusBars();
    }
    enterRac = false;
  }
}

void racChoice() {
  racRand1 = int(random(racChoices1.length));
  racRand2 = int(random(racChoices2.length));
  racRand3 = int(random(racChoices3.length));
  
  racChoice1 = racChoices1[racRand1];
  racChoice2 = racChoices2[racRand2];
  racChoice3 = racChoices3[racRand3];
}

void mousePressed() {
  if(!startButtonPressed && (mouseX >= 590 && mouseX <= 790) && (mouseY >= 600 && mouseY <= 700))
    startButtonPressed = true;
  
  if(!getStartedButtonPressed && (mouseX >= 620 && mouseX <= 760) && (mouseY >= 740 && mouseY <= 780))
    getStartedButtonPressed = true;

  if(!beginButtonPressed && (mouseX >= 780 && mouseX <= 825) && (mouseY >= 650 && mouseY <= 725))
    beginButtonPressed = true;
  
 
  //true grits
  if (mouseX >= 100 && mouseX <= 300 && mouseY >= 60 && mouseY <= 700 && enterTG){
      healthBarsWidth -= statusBarsX;
      hour += 2;
  }
  if (mouseX >= 600 && mouseX <= 800 && mouseY >= 600 && mouseY <= 700 && enterTG){
      healthBarsWidth += statusBarsX;
      hour += 2;
  }
  if (mouseX >= 1100 && mouseX <= 1300 && mouseY >= 600 && mouseY <= 700 && enterTG){
      healthBarsWidth -= statusBarsX;
      hour += 2;
  }
  
  //dorm
  if (mouseX >= 100 && mouseX <= 300 && mouseY >= 60 && mouseY <= 700 && enterDorm){
      interpersonalBarsWidth -= statusBarsX;
      hour += 2;
  }
  if (mouseX >= 600 && mouseX <= 800 && mouseY >= 600 && mouseY <= 700 && enterDorm){
      interpersonalBarsWidth += statusBarsX;
      hour += 2;
  }
  if (mouseX >= 1100 && mouseX <= 1300 && mouseY >= 600 && mouseY <= 700 && enterDorm){
      interpersonalBarsWidth -= statusBarsX;
      hour += 2;
  }
  
  //class
  if (mouseX >= 100 && mouseX <= 300 && mouseY >= 60 && mouseY <= 700 && enterClass){
      intelligenceBarsWidth -= statusBarsX;
      hour += 2;
  }
  if (mouseX >= 600 && mouseX <= 800 && mouseY >= 600 && mouseY <= 700 && enterClass){
      intelligenceBarsWidth += statusBarsX;
      hour += 2;
  }
  if (mouseX >= 1100 && mouseX <= 1300 && mouseY >= 600 && mouseY <= 700 && enterClass){
      intelligenceBarsWidth -= statusBarsX;
      hour += 2;
  }
  
  //uni center
  if (mouseX >= 100 && mouseX <= 300 && mouseY >= 60 && mouseY <= 700 && enterUC){
      interpersonalBarsWidth -= statusBarsX;
      hour += 2;
  }
  if (mouseX >= 600 && mouseX <= 800 && mouseY >= 600 && mouseY <= 700 && enterUC){
      interpersonalBarsWidth -= statusBarsX;
      hour += 2;
  }
  if (mouseX >= 1100 && mouseX <= 1300 && mouseY >= 600 && mouseY <= 700 && enterUC){
      interpersonalBarsWidth -= statusBarsX;
      hour += 2;
  }
  
  //lib
  if (mouseX >= 100 && mouseX <= 300 && mouseY >= 60 && mouseY <= 700 && enterLib){
      intelligenceBarsWidth -= statusBarsX;
      hour += 2;
  }
  if (mouseX >= 600 && mouseX <= 800 && mouseY >= 600 && mouseY <= 700 && enterLib){
      intelligenceBarsWidth += statusBarsX;
      hour += 2;
  }
  if (mouseX >= 1100 && mouseX <= 1300 && mouseY >= 600 && mouseY <= 700 && enterLib){
      intelligenceBarsWidth -= statusBarsX;
      hour += 2;
  }
  
  //rac
  if (mouseX >= 100 && mouseX <= 300 && mouseY >= 60 && mouseY <= 700 && enterRac){
      happinessBarsWidth -= statusBarsX;
      hour += 2;
  }
  if (mouseX >= 600 && mouseX <= 800 && mouseY >= 600 && mouseY <= 700 && enterRac){
      happinessBarsWidth += statusBarsX;
      hour += 2;
  }
  if (mouseX >= 1100 && mouseX <= 1300 && mouseY >= 600 && mouseY <= 700 && enterRac){
      happinessBarsWidth -= statusBarsX;
      hour += 2;
  }
}

void loadNormalStatusBars(){
  healthBar = loadImage("healthBar.png");
  happinessBar = loadImage("happinessBar.png");
  intelligenceBar = loadImage("intelligenceBar.png");
  interpersonalBar = loadImage("interpersonalBar.png");

}


void loadLowStatusBars(){
  lowHealthBar = loadImage("lowHealthBar.png");
  lowHappinessBar = loadImage("lowHappinessBar.png");
  lowIntelligenceBar = loadImage("lowIntelligenceBar.png");
  lowInterpersonalBar = loadImage("lowInterpersonalBar.png");

}


void loadEmptyStatusBars(){
  emptyHealthBar = loadImage("emptyHealthBar.png");
  emptyHappinessBar = loadImage("emptyHappinessBar.png");
  emptyIntelligenceBar = loadImage("emptyIntelligenceBar.png");
  emptyInterpersonalBar = loadImage("emptyInterpersonalBar.png");

}


void loadPlayerStats(){
  if (displayHealthBar == true && displayHappinessBar == true && displayIntelligenceBar == true && displayInterpersonalBar == true){
    fill(0);
    textSize(20);
    text("Hour: " + hour, 1310, 15);
    image(healthBar, 1250, -30, 150, 150);
    image(happinessBar, 1250, 23, 150, 150);
    image(intelligenceBar, 1250, 74, 150, 150);
    image(interpersonalBar, 1250, 119, 150, 150);

  }
}


void fillStatusBars(){
  fill(#33AA24);
  noStroke();
  rect(1303, 47, healthBarsWidth, 11);
  rect(1300, 94, happinessBarsWidth, 11);
  rect(1300, 142, intelligenceBarsWidth, 11);
  rect(1300, 190, interpersonalBarsWidth, 11);

}


void updateStatusBarColor(){
  if (healthBarsWidth <= 40){
    image(lowHealthBar, 1250, -30, 150, 150);
  }

  if (happinessBarsWidth <= 40){
    image(lowHappinessBar, 1250, -30, 150, 150);
  }

  if (intelligenceBarsWidth <= 40){
    image(lowIntelligenceBar, 1250, -30, 150, 150);
  }

  if (interpersonalBarsWidth <= 40){
    image(lowInterpersonalBar, 1250, -30, 150, 150);
  }

}

//increases week variable
void increaseNumberOfDays(){
  if (hour == 10){
    hour = 0;
    day++;

  }
}


void endScreenDrawings(){
  sadChar = loadImage("sadChar.png");
  happyChar = loadImage("happyChar.png");
  sadChar2 = loadImage("sadChar2.png");
  happyChar2 = loadImage("happyChar2.png");
  sadChar3 = loadImage("sadChar3.png");
  happyChar3 = loadImage("happyChar3.png");

}


void endScreenGood(){
  if (currentCharacter == 1){
  image(happyChar, 0, 0, 1400, 1400);
  fill(0);
  textSize(60);
  rect(160, 590, 960, 170);
  fill(255);
  text("You passed your first semester!\n           Snaps for your effort.", 610, 660);


  }

  if (currentCharacter == 2){
  image(happyChar2, 0, 0, 1400, 1400);
  fill(0);
  textSize(60);
  rect(160, 590, 960, 170);
  fill(255);
  text("You passed your first semester!\n           Snaps for your effort.", 610, 660);


  }

  if (currentCharacter == 3){
  image(happyChar3, 0, 0, 1400, 1400);
  fill(0);
  textSize(60);
  rect(160, 590, 960, 170);
  fill(255);
  text("You passed your first semester!\n           Snaps for your effort.", 610, 660);

  }

}


void endScreenBad(){
  if (currentCharacter == 1){
  image(sadChar, 0, 0, 1400, 1400);
  fill(0);
  textSize(60);
  rect(160, 590, 960, 170);
  fill(255);
  text("Remember to take care of yourself!\n           Try again next time.", 610, 660);

  }

  if (currentCharacter == 2){
  image(sadChar2, 0, 0, 1400, 1400);
  fill(0);
  textSize(60);
  rect(160, 590, 960, 170);
  fill(255);
  text("Remember to take care of yourself!\n           Try again next time.", 610, 660);

  }

  if (currentCharacter == 3){
  image(sadChar3, 0, 0, 1400, 1400);
  fill(0);
  textSize(60);
  rect(160, 590, 960, 170);
  fill(255);
  text("Remember to take care of yourself!\n           Try again next time.", 610, 660);

  }

}
