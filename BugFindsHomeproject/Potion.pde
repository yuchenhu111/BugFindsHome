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
  }
}
