//Here is my assignment!
boolean playing,end,lost,win;
int collected;
PImage startb,replayb,loseS,winS;
Shrimpguy player;
BabyShrimp[] shrimps; 
Rock[] rocks;
BabyShrimp shrimp; 
Rock rock;

void setup(){
  size(400,400);
  startb = loadImage("startbutton.png"); 
  replayb = loadImage("replaybutton.png"); 
  loseS = loadImage("lose.png"); 
  winS = loadImage("win.png"); 
  
  collected = 0;
  playing = false;
  end = false;
  lost = false;
  win= true;
  
  
  shrimps = new BabyShrimp[5];
  rocks = new Rock[10];
  player = new Shrimpguy();
  shrimp = new BabyShrimp();
  rock = new Rock();
}

void draw(){
  background(#4398c6);
  
  
  
  if (playing == true){
  player.display();
  player.move();  
  rock.display();
  rock.move();
  rock.edge();
  shrimp.display();
  shrimp.move();
  shrimp.edge();
 }
 else {
   playing = false;
   startscreen();
   player.display();
   losescreen();
 }
}



void startscreen(){
 image(startb, 200,200);
 
}

void losescreen(){
  if(lost == true){
   image(loseS, 200,200);
  }
}

void winscreen(){
  if(win == true){
   image(winS, 200,200);
  }
}
      
  
