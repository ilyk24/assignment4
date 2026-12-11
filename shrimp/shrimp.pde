//Here is my assignment!
boolean playing,end,lose;
int collected;
PImage startb;
Shrimpguy player;
BabyShrimp[] shrimps; 
Rock[] rocks;
BabyShrimp shrimp; 
Rock rock;

void setup(){
  size(400,400);
  startb = loadImage("startbutton.png"); 
  
  collected = 0;
  playing = false;
  
  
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
 }
}
void startscreen(){
 image(startb, 200,200);
}
