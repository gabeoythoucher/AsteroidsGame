class Bullet extends Floater{
  int speed = 7;
  public Bullet(Spaceship spaceship){
    //same spaceship variables
    myCenterX = spaceship.myCenterX;
    myCenterY = spaceship.myCenterY;
    myPointDirection = spaceship.myPointDirection;
    myXspeed = spaceship.myXspeed+cos(radians((float)myPointDirection))*speed;
    myYspeed = spaceship.myYspeed+sin(radians((float)myPointDirection))*speed;
    //same spaceship variables
    myColor = 255;
    xCorners = new float[2];
    yCorners = new float[2];
  }//end of initialization wa aw
  public void move(){
    myCenterX += myXspeed;
    myCenterY += myYspeed;
  }  
  public void show(){
    float travelangle = atan2((float)myYspeed, (float)myXspeed);
    stroke(0,255,0);
    line((float)myCenterX,(float)myCenterY,(float)(myCenterX+cos(travelangle) * speed),(float)(myCenterY)+sin(travelangle) * speed);
  }
}
