


abstract class Collider extends DecoratorPhysicalEntity
{
  final color GIZMO_COLLIDER_STROKE = color( 127, 255, 0 );
  final color GIZMO_COLLIDER_FILL = color( 127, 255, 0, 95 );
  
  
  public Collider( List colliders, PhysicalEntity e )
  {
    super( e );
    
    colliders.add( this );
  }
  
  abstract void handleCollision( Collider other );
  abstract AABB getAABB();
  abstract Circle getCircumscribedCircle();
  
  void renderGizmo() { super.renderGizmo(); }
  
  
  // this cannot be call while iterating "colliders"
  @Override
  void update( float deltaTimeSeconds )
  {
    super.update( deltaTimeSeconds );
    
    if ( e.containsMessage( EntityMessage.DIED ) )
    {
      collidersShip.remove( this );
      collidersProjectiles.remove( this );
      collidersAsteroids.remove( this );
    }
  }
}



class ColliderCircle extends Collider
{
  
  
  public ColliderCircle( List colliders, PhysicalEntity e )
  {
    super( colliders, e );
  }
  
    
  void handleCollision( Collider other )
  {
    if ( ! ( other instanceof ColliderCircle ) )
      return;
      
    if ( PVector.dist( this.getPosition(), other.getPosition() ) >= ( this.getDiameter() + other.getDiameter() ) * 0.5 )
      return;
      
    this.die();
    other.die();
  }
  
  
  @Override
  public AABB getAABB()
  {
    return new AABB( getPosition().x, getPosition().y, getDiameter(), getDiameter() );
  }
  
  
  @Override
  public Circle getCircumscribedCircle()
  {
    return new Circle( getPosition().x, getPosition().y, getDiameter()*0.5f );
  }
  
  
  @Override
  public void renderGizmo()
  {
    super.renderGizmo();
    push();
      translate( getPosition().x, getPosition().y );
      rotate( getRotation() );
      scale( getScale() );
      strokeWeight( GIZMO_STROKE_WEIGHT );
      stroke( GIZMO_COLLIDER_STROKE );
      fill( GIZMO_COLLIDER_FILL );
      circle( 0, 0, getDiameter() );
    pop();
  }
}
