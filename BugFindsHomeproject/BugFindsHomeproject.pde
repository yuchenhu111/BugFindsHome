//initiallize the buggy
Protagonist buggy;

//initialize the arraylists for moving bugs
movingbugs[] bugs = new movingbugs[3];

//initialize potion
Potion potion;

//initialize button for potion
boolean potioncollect = false;

//start with the background
void setup() {
  size(400,400);
  noStroke();
  
    //generate potion
  potion = new Potion();
  
  //generate the buggy
  buggy = new Protagonist();
  
  
  //use loop to summon movingbugs
  for(int mb = 0; mb < bugs.length; mb = mb+1) {
    bugs[mb] = new movingbugs();
  }
}

void draw(){
  
  //call protagonist function
    buggy.display();
  
//draw the background and the lane
 background(139,69,19);
 
 //draw the road to the house
 fill (152,251,152);
 rect(160,20,60,400);
 
     //draw the small fireflies on the road
 for(int firefly = 20; firefly <= 400; firefly = firefly + 20){
   noStroke();
   fill(random(220,255),255,random(0,20));
   ellipse(165,firefly,random(2,8),5);
 }
 
  for(int firefly = 20; firefly <= 400; firefly = firefly + 20){
    noStroke();
   fill(random(220,255),255,random(0,20));
   ellipse(215,firefly,random(2,8),5);
 }
 
   //draw the house
   stroke(0);
   fill(175,35,35);
   rect(140,20,100,40);
   fill(255);
   triangle(140,20,190,0,240,20);
   fill(100,67,30);
   rect(180,40,20,20);
   fill(255,215,0);
   ellipse(195,50,2,2);
 
 //draw the nest for big bugs
   for(int nest = 140; nest <= 360; nest = nest + 140){
     fill(60);
     ellipse(40,nest,100,60);
     fill(125,0,125);
     ellipse(50,nest-20,60,40);
     ellipse(60,nest+20,40,20);
     ellipse(10,nest-20,15,20);
     ellipse(10,nest+25,30,20);
   }
     
     for(int nest = 140; nest <= 360; nest = nest + 140){
     fill(60);
     ellipse(370,nest,100,60);
     fill(125,0,125);
     ellipse(350,nest-20,60,40);
     ellipse(360,nest+20,40,20);
     ellipse(390,nest-20,15,20);
     ellipse(390,nest+25,30,20);
     }
     
     //do function for button potioncollect
     if(potioncollect) {
       buggy.speed = 4.5;
     }
   
       //call function potion
    potion.display();
    potion.collect();
//call protagonist function
    buggy.display();
    buggy.detectp();
    
    
    //call functions for moving bugs
    for(int mb = 0; mb < bugs.length; mb = mb+1) {
    bugs[mb].move();
    bugs[mb].display();
    }    
}

//function to control the movement of buggy
void keyPressed() {
  if(key == 'w' || keyCode == UP) {
    buggy.position.y = buggy.position.y-buggy.speed;
  }
  if(key == 's' || keyCode == DOWN) {
    buggy.position.y = buggy.position.y+buggy.speed;
    //make sure buggy will not getting lost to out of screen
    buggy.position.y = constrain(buggy.position.y, 0,height-35);
  }
}
