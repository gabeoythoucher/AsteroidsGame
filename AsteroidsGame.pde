//your variable declarations here
Spaceship bob;
ArrayList<asteriod> greg = new ArrayList <asteriod>();
ArrayList<decor> circ = new ArrayList <decor>();
decor arrow;
ArrayList<Star> george = new ArrayList<Star>();
ArrayList<Bullet> jon = new ArrayList<Bullet>();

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


public void closeststroid(float X, float Y, ArrayList<asteriod> list){
  float cls = dist(X,Y,(float)list.get(0).myCenterX,(float)list.get(0).myCenterY);
  int num = 0;
  for(int i = 1 ; i< list.size();i++){
    if(cls>dist(X,Y,(float)list.get(i).myCenterX,(float)list.get(i).myCenterY)){
      cls = dist(X,Y,(float)list.get(i).myCenterX,(float)list.get(i).myCenterY);
      num = i;
    }
  }
  list.remove(num);
}


public void setup() 
{
  size(1200,700);
  bob = new Spaceship(255);
  for(int i = 0;i<30;i++){
    greg.add(new asteriod(10));
  }
  for(int i =0; i<=greg.size()-1;i++){
    circ.add(new decor(greg.get(i),0,0,255,0,0,false));
  }
  arrow = new decor(bob,0,0,0,255,0,false);
  for(int i =0;i< 50;i++){
    george.add(new Star());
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
  for(int i =0;i< george.size();i++){
    george.get(i).show();
  }// stars
  bob.show();
  arrow.show();
  
  for(int i = 0;i<jon.size();i++){
    jon.get(i).move();
    jon.get(i).show();
    if(jon.get(i).myCenterX>width||jon.get(i).myCenterX<0||jon.get(i).myCenterY>height||jon.get(i).myCenterY<0){
      jon.remove(i);
    } 
  }
  
  
  for(int i = 0;i<greg.size();i++){
    greg.get(i).move();
    greg.get(i).show();
    circ.get(i).move();
    circ.get(i).show();
  }// asteriod and center of asteriod show and move
  noStroke();
  fill(0);
  rect(0,-2,width,4);
  
  for(int i = 0; i<jon.size();i++){
    //ellipse((int)jon.get(i).myCenterX,(int)jon.get(i).myCenterY,3,3);
    if(pointcrashed((int)jon.get(i).myCenterX,(int)jon.get(i).myCenterY)){
      fill(255);
      ellipse((float)jon.get(i).myCenterX,(float)jon.get(i).myCenterY,10,10);
      closeststroid((float)jon.get(i).myCenterX,(float)jon.get(i).myCenterY,greg);
      jon.remove(i);
    }
  }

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
}
