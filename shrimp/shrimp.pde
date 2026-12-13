//Here is my assignment!
boolean playing,end,lost,win;
int collected;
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
  win= true;  
  rocks = new Rock[8];
   for (int r = 0; r < 8; r++){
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
  player.display();
  player.move();  
   for (int i = 0; i < 8; i ++){
     rocks[i].display();
     rocks[i].move();
   }
  for (int i = 0; i < 5; i ++){
     shrimps[i].display();
     shrimps[i].move();
  }
  
  
  

  }
 else {
   playing = false;
   player.display();
   startscreen();
 }
}
















void replayButton(){
  
}


void startscreen(){
 image(startb, 200,200);
 if (mousePressed == true && mouseX < 200 + startb.width/2 && mouseX > 200 - startb.width && mouseY <200 + startb.height && mouseY > 200 - startb.height){
 playing = true ;
 }
}

void losescreen(){
   image(loseS, 200,200);
  }


void winscreen(){
   image(winS, 200,200);
  }

      
  
