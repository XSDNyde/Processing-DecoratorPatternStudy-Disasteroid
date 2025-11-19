

abstract class DecoratorPhysicalEntity implements PhysicalEntity
{
  PhysicalEntity e;
  
  
  DecoratorPhysicalEntity( PhysicalEntity e )
  {
    this.e = e;
  }
    
    
  public void setPosition( PVector position ) { e.setPosition( position ); }
  public void setPosition( float pX, float pY ) { e.setPosition( pX, pY ); }
  public void setVelocity( PVector velocity ) { e.setVelocity( velocity ); }
  public void setVelocity( float vX, float vY ) { e.setVelocity( vX, vY ); }
  public void setVelocityMaximum( float velocityMaximum ) { e.setVelocityMaximum( velocityMaximum ); }
  public void addAcceleration( PVector acceleration ) { e.addAcceleration( acceleration ); }
  public void addAcceleration( float aX, float aY ) { e.addAcceleration( aX, aY ); }
  public void setRotation( float rotation ) { e.setRotation( rotation ); }
  public void setScale( float scale ) { e.setScale( scale ); }
  public void setDiameter( float diameter ) { e.setDiameter( diameter ); }
  public PVector getPosition() { return e.getPosition(); }
  public PVector getVelocity() { return e.getVelocity(); }
  public float getRotation() { return e.getRotation(); }
  public float getScale() { return e.getScale(); }
  public float getDiameter() { return e.getDiameter(); }
  // general entity
  public void update( float deltaTimeSeconds ) { e.update( deltaTimeSeconds ); }
  public void render() { e.render(); }
  public void renderGizmo() { e.renderGizmo(); }
  public void die() { e.die(); }
  // messaging system
  public void addMessage( EntityMessage eM ) { e.addMessage( eM ); }
  public void removeMessage( EntityMessage eM ) { e.removeMessage( eM ); }
  public boolean containsMessage( EntityMessage eM ) { return e.containsMessage( eM ); }
}
