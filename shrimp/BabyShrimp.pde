class BabyShrimp{
  PVector location;
  PVector velocity; 
  PVector accel; 
  PImage babyshrimp;
  boolean collected;
  BabyShrimp(){
  location = new PVector(random(30,350),random(250,1000));
  velocity = new PVector(0,-2);
  }

void display(){
  imageMode(CENTER);
  babyshrimp = loadImage("babyshrimp.png"); 
  image(babyshrimp, location.x, location.y);
 }

void move(){
  location.add(velocity); 
  if (location.y < 0 - babyshrimp.height/2){
  velocity = new PVector(0,0);
  }
 }
boolean collected(){
  if (player.position.x > location.x - babyshrimp.height/2 && player.position.x < location.x + babyshrimp.height/2 && player.position.y > location.y - babyshrimp.height/2 && player.position.y < location.y + babyshrimp.height/2){
   return true;
   } else {
    return false;
}
}
}
