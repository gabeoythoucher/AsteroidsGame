class Spaceship extends Floater  
{   
  public int[] importantXPoints;
  public int[] importantYPoints;
  public Spaceship(int clr){
    corners = 26;
    yCorners = new float[]{-17,-14,-13,-10,-5,-2,2,5,10,13,14,17,20,17,14,13,10,5,2,-2,-5,-10,-13,-14,-17,-20,-17};
    xCorners = new float[]{23,19,2,2,4,6,6,4,2,2,19,23,0,-23,-19,-2,-2,-4,-6,-6,-4,-2,-2,-19,-23,0,23};
    for(int i = 0; i<xCorners.length;i++){
      xCorners[i]/=1.5;
      yCorners[i]/=1.5;
    }
    myColor = clr;
    myCenterX = (float)width/2;
    myCenterY = (float)height/2;
    myXspeed = 0;
    myYspeed = 0;
    myPointDirection = 0;
    importantXPoints = new int[]{(int)xCorners[0],(int)xCorners[11],(int)xCorners[12],(int)xCorners[13],(int)xCorners[24],(int)xCorners[25]};
    importantYPoints = new int[]{(int)yCorners[0],(int)yCorners[11],(int)yCorners[12],(int)yCorners[13],(int)yCorners[24],(int)yCorners[25]};
    for(int i = 0;i<6;i++){
      if(importantXPoints[i]>0){
        importantXPoints[i] +=3;
      }else{
        importantXPoints[i] -=3;
      }
      
      if(importantYPoints[i]>0){
        importantYPoints[i] +=3;
      }else{
        importantYPoints[i] -=3;
      }
    }
  }
}
