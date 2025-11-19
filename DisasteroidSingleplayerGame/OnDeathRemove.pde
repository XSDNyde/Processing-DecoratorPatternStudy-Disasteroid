


class OnDeathRemove extends OnDeath
{
  OnDeathRemove( PhysicalEntity e )
  {
    super( e );
  }
  
  
  @Override
  void deathTrigger()
  {
    gameObjectsToBeRemoved.add( this );
  }
}
