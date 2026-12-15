//Here is my assignment!
boolean playing,end,lost,win,shrimpSpawn,rockSpawn;
int collected,timer,shrimpTimer,rockTimer;
float y;
PImage startb,replayb,loseS,winS;
Shrimpguy player;
BabyShrimp[] shrimps; 
Rock[] rocks;


void setup(){
  size(400,400);
  startb = loadImage("startbutton.png"); 
  replayb = loadImage("replaybutton.png"); 
  loseS = loadImage("lose.png"); 
  winS = loadImage("win.png"); 
  
  playing = false;
  end = false;
  lost = false;
  win= false;  
  collected = 0 ;
  
  timer = 0;
  //shrimpTimer = 0;
  // rockTimer = 0;
  // shrimpSpawn = false;
  // rockSpawn = false;
  // temp solution for spawn
  
  rocks = new Rock[5];
   for (int r = 0; r < 5; r++){
     rocks[r] = new Rock();
   }
  shrimps = new BabyShrimp[5];
  for (int s = 0; s < 5; s++){
    shrimps[s] = new BabyShrimp();
   }
  player = new Shrimpguy();
  
}

void draw(){
  background(#4398c6);
  
  //once playing  is true it starts the game
  if (playing == true){    
   timer = timer + 1; 
   
   // spawn location fix temporary
   // shrimpTimer = shrimpTimer +1;
   //if (shrimpTimer == 200){
   // shrimpTimer = 0;
   // }
   //
       
   
   if (end ==false) {
   // player object calls
   player.display();
   player.move();    
   
   // the rock array
   for (int i = 0; i < 5; i ++){
     rocks[i].display();
     rocks[i].move();
     if (rocks[i].hit() == true){
     lost = true;
    }
   }
  //the babyshrimp array
    for (int i = 0; i < 5; i ++){
     shrimps[i].display();
     shrimps[i].move();
     
     //counting the collected variable
      if (shrimps[i].collected() == true){
      collected = collected + 1;
    }
    // println(collected); checkign values for debugging
   }
   //win/lose conditions 
     if (lost == true){
       losescreen();
     }
     if (collected == 5){
       win = true;
      }
    
    
    }
    //trigger ending 
      if (timer >= 420){
       end = true;
       ending();
       if (timer >= 600){
          if (collected !=5){
              losescreen();
          }
           if (win == true){
           winscreen();
       }
      }
     }
  }
  
  else {
   player.display();
   startButton();
   } 
 }




// temp fix for location spawn problems 
boolean shrimpSpawn(){
  if (shrimpTimer <= 200){
    return true;
  }
    else {
      return false;
  }
}


//ending sequence "animation"
void ending(){
  rectMode(CENTER);
  noStroke();
  fill(#d1c3a1);
  rect(200,400,400,y);
   if (y <= 200){
    y = y + 2;
   }
   player.display();
   player.end();
}


// replay button, resetting the values
void replayButton(){
  image(replayb, 200,350);
   if (mousePressed == true && mouseX < 200 + replayb.width/2 && mouseX > 200 - replayb.width && mouseY <350 + replayb.height && mouseY > 350 - replayb.height){
  timer = 0; 
  collected = 0;
  lost = false;
  win = false;
  end = false;
  frameCount = -1;
 }
}

// starting button 
void startButton(){
 image(startb, 200,200);
 if (mousePressed == true && mouseX < 200 + startb.width/2 && mouseX > 200 - startb.width && mouseY <200 + startb.height && mouseY > 200 - startb.height){
 playing = true ;
 }
}

//lose screen
void losescreen(){
   image(loseS, 200,200);
   replayButton(); 
   
  }

//win screen
void winscreen(){
   image(winS, 200,200);
   replayButton(); 
  }

      
  
