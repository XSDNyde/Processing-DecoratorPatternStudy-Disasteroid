


class LimitedTime extends DecoratorPhysicalEntity
{
  float timeLimitSeconds;
  
  
  public LimitedTime( float seconds, PhysicalEntity e )
  {
    super( e );
    
    this.timeLimitSeconds = seconds;
  }
  
  
  @Override
  public void update( float deltaTimeSeconds )
  {
    super.update( deltaTimeSeconds );
    
    timeLimitSeconds -= deltaTimeSeconds;
    
    if ( timeLimitSeconds < 0f )
      addMessage( EntityMessage.DIED );
  }
}
