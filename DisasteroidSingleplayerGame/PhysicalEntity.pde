/* This ist the proxy class to be used to access PhysicalEntityRealization */


interface PhysicalEntity extends Entity
{
  public void setPosition( PVector position );
  public void setPosition( float pX, float pY );
  public void setVelocity( PVector velocity );
  public void setVelocity( float vX, float vY );
  public void setVelocityMaximum( float velocityMaximum );
  public void addAcceleration( PVector acceleration );
  public void addAcceleration( float aX, float aY );
  public void setRotation( float rotation );
  public void setScale( float scale );
  public void setDiameter( float diameter );
  public PVector getPosition();
  public PVector getVelocity();
  public float getRotation();
  public float getScale();
  public float getDiameter();
}
