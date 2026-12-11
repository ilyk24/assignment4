class BabyShrimp{
  PVector location;
  PVector velocity; 
  PVector accel; 
  PImage babyshrimp;
  BabyShrimp(){
  location = new PVector();
  velocity = new PVector(0,-2);
  }

void display(){
  imageMode(CENTER);
  babyshrimp = loadImage("babyshrimp.png"); 
  image(babyshrimp, location.x, location.y);
 }

void move(){
  location.add(velocity); 
  
 }
}
