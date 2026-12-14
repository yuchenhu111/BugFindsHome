class movingbugs {
  //set variables for movingbugs
  PVector position;
  float velocity;
  int size;
  
  movingbugs() {
    
   //summon movingbugs in different positions
   position = new PVector(random(20,300),random(100,300));
   
   //give random speed to them
   velocity = random(2,3);
   
   //set size
   size = 30;
  }
  
  void move() {
    position.x = position.x + velocity;
    
    //make sure they turn back when hitting edge;
    if(position.x > width-20 || position.x < 20) {
      velocity = velocity*-1;
    }
  }
    
    void display() {
      //draw movingbugs
      fill(200,50,50);
      ellipse(position.x,position.y,size,size);
      fill(0);
      ellipse(position.x-3,position.y+3,4,2);
      ellipse(position.x+5,position.y+3,4,2);
      ellipse(position.x+2,position.y+8,10,2);
      line(position.x-6,position.y-15,position.x-15,position.y-25);
      line(position.x+6,position.y-15,position.x+15,position.y-25);
      fill(200,50,50);
      ellipse(position.x-size,position.y,size,size);
      ellipse(position.x-size*2,position.y,size,size);
       fill(0);
      ellipse(position.x-size*2-3,position.y+3,4,2);
      ellipse(position.x-size*2+5,position.y+3,4,2);
      ellipse(position.x-size*2+2,position.y+8,10,2);
      line(position.x-size*2-6,position.y-15,position.x-size*2-15,position.y-25);
      line(position.x-size*2+6,position.y-15,position.x-size*2+15,position.y-25);
    }
}
   
