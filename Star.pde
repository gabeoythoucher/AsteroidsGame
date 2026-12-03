class Star{
  private int x,y;
  public Star(){
    x = (int)(Math.random()*width);
    y = (int)(Math.random()*height);
  }
  public void show(){
    fill(255,255,255);
    noStroke();
    ellipse(x,y,2,2);
  }
}
