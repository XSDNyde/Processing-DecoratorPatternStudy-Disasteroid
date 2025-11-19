


abstract class OnDeath extends DecoratorPhysicalEntity
{
  
  
  OnDeath( PhysicalEntity e )
  {
    super( e );
  }
  
  
  final void update( float deltaTimeSeconds )
  {
    super.update( deltaTimeSeconds );
    
    if ( e.containsMessage( EntityMessage.DIED ) )
      deathTrigger();
  }
  
  
  abstract void deathTrigger();
}
