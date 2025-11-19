import java.util.function.Consumer;



class OnDeathConsume extends OnDeath
{
  Consumer<PhysicalEntity> c;
  
  
  OnDeathConsume( Consumer<PhysicalEntity> c, PhysicalEntity e )
  {
    super( e );
    this.c = c;
  }
  
  
  @Override
  void deathTrigger()
  {
    c.accept( this );
  }
}
