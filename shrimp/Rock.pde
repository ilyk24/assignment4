class Rock{
  PVector location;
  PVector velocity; 
  PVector accel; 
  PImage rock;
  boolean hit;
  Rock(){
    location = new PVector(random(width),random(380, 800));
    velocity = new PVector(0, -2);
}

//show the rock
void display(){
  imageMode(CENTER);
  rock= loadImage("rock.png"); 
  image(rock, location.x, location.y);
}
//move the rock
void move(){
   location.add(velocity); 
     if (location.y < 0 - rock.height/2){
   location.y = random(420, 800);
   location.x = random(0 + rock.width/2, 400 - rock.width/2);
  } 
 }
 //detect if player hit rock
boolean hit(){
  if (player.position.x + 10  > location.x - rock.width/2 && player.position.x -10 < location.x + rock.width/2 && player.position.y + 10 > location.y - rock.height/2 && player.position.y -10 < location.y + rock.height/2){
    return true;
   } else {
     return false;
  }
 }
}
 
