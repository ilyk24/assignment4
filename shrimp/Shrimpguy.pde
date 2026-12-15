class Shrimpguy{
  PVector position;
  PVector velocity; 
  PImage shrimp;
  Shrimpguy(){
  position = new PVector(200,150);
  velocity = new PVector(0,1);
}
void display(){
  imageMode(CENTER);
  shrimp = loadImage("shrimpguy.png"); 
  image(shrimp, position.x, position.y);
}

void move(){
  position.x = mouseX;
 } 
 
void end(){
   position.add(velocity);
   if  (position.y >= 300){
     velocity = new PVector(0,0);
  }
 }
}
