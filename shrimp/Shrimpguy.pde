class Shrimpguy{
  PVector position;
  PVector velocity; 
  PImage shrimp;
  Shrimpguy(){
  position = new PVector(200,150);
  velocity = new PVector(0,1);
}

//display player
void display(){
  imageMode(CENTER);
  shrimp = loadImage("shrimpguy.png"); 
  image(shrimp, position.x, position.y);
}
//move for player
void move(){
  position.x = mouseX;
 } 
 
 //ending sequence
 
void end(){
   position.add(velocity);
   if  (position.y >= 300){
     velocity = new PVector(0,0);
  }
 }
}
