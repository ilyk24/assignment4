class Rock{
  PVector location;
  PVector velocity; 
  PVector accel; 
  PImage rock;
  Rock(){
    location = new PVector(random(width),random(200,300));
    velocity = new PVector(0,-2);
}

void display(){
  imageMode(CENTER);
  rock= loadImage("rock.png"); 
  image(rock, location.x, location.y);
}

void move(){
   location.add(velocity); 
 } 
 void edge(){
  if (location.y < 0 - rock.height/2){
  velocity = new PVector(0,0);
  }
 }
}
