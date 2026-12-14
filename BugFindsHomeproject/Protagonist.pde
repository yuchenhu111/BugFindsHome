class Protagonist {
  
  //create the variables for buggy
  PVector position;
  int size;
  float speed;
  color c;
  
  Protagonist() {
    //give varaibles a value
    position = new PVector(174,360);
    size = 30;
    speed = 3;
    c = color(255,220,0);
  }
  
  //draw the buggy
  void display() {
    fill(c);
    rect(position.x,position.y,size,size);
    stroke(0);
    strokeWeight(2);
    line(position.x+10, position.y+5, position.x+10, position.y+15);
    line(position.x+20, position.y+5, position.x+20, position.y+15);
    arc(position.x+15, position.y+20, 10,5,0,PI);
    line(position.x+5,position.y,position.x,position.y-10);
    line(position.x+25,position.y,position.x+30,position.y-10);
  }

//detection for collecting the potion
void detectp() {
  if(position.y <= 270) {
    potioncollect = true;
    c = c-200;
  }
}

//detection for win
void detectwin() {
  if(position.y <= 60) {
    win = true;
  }
}

}


    
