


interface GUIEntity extends Entity
{
  public void setPosition( PVector position );
  public void setPosition( float pX, float pY );
  public void setRotation( float rotation );
  public void setScale( float scale );
  public void setExtents( PVector extents );
  public void setExtents( float width, float height );
  public PVector getPosition();
  public float getRotation();
  public float getScale();
  public PVector getExtents();
}
