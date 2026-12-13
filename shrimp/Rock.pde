class Rock{
  PVector location;
  PVector velocity; 
  PVector accel; 
  PImage rock;
  boolean hit;
  Rock(){
    location = new PVector(random(width),random(250, 800));
    velocity = new PVector(0,0);
}

void display(){
  imageMode(CENTER);
  rock= loadImage("rock.png"); 
  image(rock, location.x, location.y);
}

void move(){
   velocity = new PVector(0, -3);
   location.add(velocity); 
     if (location.y < 0 - rock.height/2){
   location.y = 400 + rock.height/2;
   location.x = random(0 + rock.width/2, 400 - rock.width/2);
  } 
 }
 
 
}
 
