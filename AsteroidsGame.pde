//your variable declarations here
Spaceship bob;
asteriod[] greg = new asteriod[3];
decor[] circ= new decor[greg.length];
decor arrow;
Star[] george = new Star[30];
ArrayList<Bullet> jon;

public boolean accelerating,turningLeft,turningRight, shooting;
public void keyPressed() {
  if (key == 'w' || key == 'W') { accelerating = true; }
  if (key == 'a' || key == 'A') { turningLeft = true; }
  if (key == 'd' || key == 'D') { turningRight = true; }
  if (key == ' '){shooting = true;}
  if (key == 's' || key == 'S') {
    accelerating = false;
    turningLeft = false;
    turningRight = false;
    bob.myCenterX=(float)Math.random()*width;
    bob.myCenterY=(float)Math.random()*height;
    bob.myXspeed = 0;
    bob.myYspeed = 0;
    bob.myPointDirection = Math.random()*360;
  }
}

public void keyReleased() {
  if (key == 'w' || key == 'W') { accelerating = false; }
  if (key == 'a' || key == 'A') { turningLeft = false; }
  if (key == 'd' || key == 'D') { turningRight = false; }
  if (key == ' '){shooting = false;}
}

public boolean pointcrashed(int X,int Y){
  int clr;
  double r,g,b;
  clr = get(X,Y);
  r = red(clr); 
  g = green(clr);
  b = blue(clr);
  return (r == g && g == b && r == 125);
}// color checker

public void setup() 
{
  size(1200,700);
  bob = new Spaceship(255);
  for(int i = 0;i<greg.length;i++){
    greg[i] = new asteriod();
  }
  for(int i =0; i<=circ.length-1;i++){
    circ[i] = new decor(greg[i],0,0,255,0,0,false);
  }
  arrow = new decor(bob,0,0,0,255,0,false);
  jon = new ArrayList<Bullet>();
  for(int i =0;i< george.length;i++){
    george[i]= new Star();
  }
  pixelDensity(1);
}//           end of setup
public void draw() 
{
  if(accelerating){bob.accelerate(.125);}
  if(turningLeft){bob.turn(-5);}
  if(turningRight){bob.turn(5);}
  if(shooting){ jon.add(new Bullet(bob));}
  //        buttons and stuff
  background(1);
  bob.move();
  arrow.move();
  for(int i =0;i< george.length;i++){
    george[i].show();
  }// stars
  bob.show();
  arrow.show();
  
  for(int i = 0;i<jon.size();i++){
    jon.get(i).move();
    jon.get(i).show();
  }
  
  for(int i = 0;i<greg.length;i++){
    greg[i].move();
    greg[i].show();
    circ[i].move();
    circ[i].show();
  }// asteriod and center of asteriod show and move
 
  
  

float dRadians = radians((float)bob.myPointDirection);
float cosAngle = cos(dRadians);
float sinAngle = sin(dRadians);

for (int i = 0; i < 6; i++) {
  float localX = bob.importantXPoints[i];
  float localY = bob.importantYPoints[i];
  int screenX = (int)bob.myCenterX + (int)(localX * cosAngle - localY * sinAngle);
  int screenY = (int)bob.myCenterY + (int)(localX * sinAngle + localY * cosAngle);
  fill(0, 255, 0);
  noStroke();
  //ellipse(screenX, screenY, 5, 5);
  
  
  if (pointcrashed(screenX, screenY)) {
    fill(255, 0, 0);
    ellipse(screenX, screenY, 10, 10);
    println(i);
    println("(" + localX + ", " + localY + "," + "3" + "3" + ")");
    println("(" + screenX + ", " + screenY + ")");
    println("("+ bob.myXspeed + ", " + bob.myYspeed +")");
    println();
    noLoop();
  }
}
  
  
  
  
/*  
  fill(0);
  noStroke();
  //ellipse(16,12,1,1);
  int Xpoint,Ypoint;//chect for loops stuff
  for(int i = 0; i < 6;i++){
    Xpoint = bob.importantXPoints[i];
    Ypoint = bob.importantYPoints[i];
    translate((float)bob.myCenterX,(float)bob.myCenterY);
    float dRadians = (float)(bob.myPointDirection*(Math.PI/180));
    rotate(dRadians);
    fill(0,255,0);
    //ellipse(Xpoint,Ypoint,5,5);
    rotate(-1*dRadians);
    if(pointcrashed(Xpoint,Ypoint)){
      fill(255,0,0);
      //stroke(1);
      ellipse(Xpoint,Ypoint,10,10);
      //error finder
      println(bob.importantXPoints[i]);
      println(bob.importantYPoints[i]);
      println(i);
      //error finder
      noLoop();
    }
    translate(-1*(float)bob.myCenterX, -1*(float)bob.myCenterY);
  }//collision checker 
  
*/
  
}
