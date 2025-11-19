


abstract class Weapon extends DecoratorPhysicalEntity
{
  Weapon( PhysicalEntity e )
  {
    super( e );
  }
  
  
  abstract public void fire();
  
  
  public void update( float deltaTimeSeconds )
  {
    super.update( deltaTimeSeconds );
  }
}
