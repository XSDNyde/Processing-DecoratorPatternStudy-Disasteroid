/* Gives player ship-style control to an Entity */


class ShipControl extends DecoratorPhysicalEntity implements Ship
{
  final float SHIP_ACCELERATION = 500f;
  final float SHIP_TURN_SPEED_RADIANS_PER_SECOND = radians( 5f );
  final float SHIP_VELOCITY = 200f;
  final float SHIP_VELOCITY_MAXIMUM = 200f;
  final float SHIP_BRAKE_PERCENT = 0.05f;
  
  
  ShipControl( PhysicalEntity gO )
  {
    super( gO );
    gO.setVelocityMaximum( SHIP_VELOCITY_MAXIMUM );
  }
  
  
  void accelerateForward()
  {
    e.addAcceleration( PVector.fromAngle( e.getRotation() ).setMag( SHIP_ACCELERATION ) );
    // tell the sprite renderer to show the flame
    e.addMessage( EntityMessage.SHIP_SHOW_THRUSTER_FLAME );
  }
  
  
  void brake()
  {
    e.setVelocity( e.getVelocity().mult( 1f - SHIP_BRAKE_PERCENT ) );
  }
  
  
  void moveForward()
  {
    e.setVelocity( PVector.fromAngle( e.getRotation() ).setMag( SHIP_VELOCITY ) );
  }
  
  
  void turnLeft()
  {
    e.setRotation( e.getRotation() - SHIP_TURN_SPEED_RADIANS_PER_SECOND );
  }
  
  
  void turnRight()
  {
    e.setRotation( e.getRotation() + SHIP_TURN_SPEED_RADIANS_PER_SECOND );
  }
}
