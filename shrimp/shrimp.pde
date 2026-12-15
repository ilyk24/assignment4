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
  shrimpTimer = 0;
  rockTimer = 0;
  shrimpSpawn = false;
  rockSpawn = false;
  
  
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
  
  if (playing == true){
 
    
   timer = timer + 1; 
   shrimpTimer = shrimpTimer +1;
   if (shrimpTimer == 200){
     shrimpTimer = 0;
     }

    if (timer >= 420){
       end = true;
       ending();
       if (timer >= 600){
          if (lost == true){
               losescreen();
          }
          if (win == true){
           winscreen();
       }
      }
     }
       
   if (end ==false) {
   player.display();
   player.move();    
   for (int i = 0; i < 5; i ++){
     rocks[i].display();
     rocks[i].move();
     if (rocks[i].hit() == true){
     lost = true;
    }
   }
  
    for (int i = 0; i < 5; i ++){
     shrimps[i].display();
     shrimps[i].move();
      if (shrimps[i].collected() == true){
      collected = collected + 1;
    }
    println(collected);
   }
     if (collected == 5){
       win = true;
      }
  }
  }
  
  else {
   player.display();
   startButton();
   } 
 }





boolean shrimpSpawn(){
  if (shrimpTimer <= 200){
    return true;
  }
    else {
      return false;
  }
}



void ending(){
  rectMode(CENTER);
  noStroke();
  fill(#d1c3a1);
  rect(200,400,400,y);
   if ( y <= 200){
    y = y + 2;
   }
   player.display();
  player.end();
}



void replayButton(){
  image(replayb, 200,350);
   if (mousePressed == true && mouseX < 200 + replayb.width/2 && mouseX > 200 - replayb.width && mouseY <350 + replayb.height && mouseY > 350 - replayb.height){
  timer = 0; 
  collected = 0;
  lost = false;
  win = false;
  frameCount = -1;
 }
}


void startButton(){
 image(startb, 200,200);
 if (mousePressed == true && mouseX < 200 + startb.width/2 && mouseX > 200 - startb.width && mouseY <200 + startb.height && mouseY > 200 - startb.height){
 playing = true ;
 }
}

void losescreen(){
   image(loseS, 200,200);
   replayButton(); 
   
  }


void winscreen(){
   image(winS, 200,200);
   replayButton(); 
  }

      
  
