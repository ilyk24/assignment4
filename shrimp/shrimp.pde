//Here is my assignment!
boolean playing,end,lose;
int collected;

Shrimpguy player;
BabyShrimp[] shrimps; 
Rock[] rocks;

void setup(){
  size(400,400);
  collected = 0;
  shrimps = new BabyShrimp[5];
  rocks = new Rock[5];
  player = new Shrimpguy();
}

void draw(){
  background(#4398c6);
  player.display();
}
