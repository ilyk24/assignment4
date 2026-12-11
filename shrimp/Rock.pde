class Rock{
  PVector location;
  PVector velocity; 
  PVector accel; 
  PImage rock;
  Rock(){
    location = new PVector();
    velocity = new PVector();
}

void display(){
  imageMode(CENTER);
  rock= loadImage("rock.png"); 
  image(rock, location.x, location.y);
}

void move(){
  
}
}
