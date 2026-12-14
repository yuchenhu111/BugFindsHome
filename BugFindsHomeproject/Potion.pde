class Potion {
  
  //set the varables
  int size;
  PVector position;
  
  Potion() {
    size = 20;
    position = new PVector(190,270);
  }
  
  //draw the potion
  void display() {
    fill(200,160,255);
    ellipse(position.x,position.y,size,size);
    fill(120);
    rect(position.x-5,position.y-20,10,10);
  }


void collect() {
  if(potioncollect){
    noStroke();
    fill(152,251,152);
    rect(175,245,size*2,size*2);
    stroke(0);
  }
}
}
