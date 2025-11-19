


class AABB
{
  PVector position;
  PVector extents;
  
  public AABB( float x, float y, float width, float height )
  {
    this.position = new PVector( x, y );
    this.extents = new PVector( width, height );
  }
}



class Circle
{
  PVector position;
  float radius;
  
  public Circle( float x, float y, float radius )
  {
    this.position = new PVector( x, y );
    this.radius = radius;
  }
}
