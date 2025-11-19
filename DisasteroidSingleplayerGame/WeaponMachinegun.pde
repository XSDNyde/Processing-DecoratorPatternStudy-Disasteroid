


class WeaponMachinegun extends Weapon
{
  final float COOLDOWN_SECONDS = 0.5f;
  final float BULLET_DIAMETER = 20f;
  final float BULLET_SPEED = 350f;
  final float LIMIT_LIFETIME_SECONDS = 3f;
  
  float cooldownActive = 0f;
  
  
  public WeaponMachinegun( PhysicalEntity e )
  {
    super( e );
  }
  
  
  @Override
  public void fire()
  {
    if ( cooldownAvailable() )
    {
      spawnBullet();
      addMessage( EntityMessage.SHIP_SHOW_NOZZLE_FLASH );
    }
  }
  
  
  @Override
  public void update( float deltaTimeSeconds )
  {
    super.update( deltaTimeSeconds );
    
    if ( cooldownActive > 0f )
      cooldownActive -= deltaTimeSeconds;
  }
  
  
  private boolean cooldownAvailable()
  {
    return cooldownActive <= 0f;
  }
  
  
  void spawnBullet()
  {
    PVector placementSpot = PVector.fromAngle( getRotation() ).setMag( getDiameter()*0.5f ).add( getPosition() );
    float direction = getRotation();
    
    PhysicalEntity bullet = new ColliderCircle( collidersProjectiles,
                              new RendererBullet(
                                new LimitedTime( LIMIT_LIFETIME_SECONDS,
                                  new ScreenWrapper( 
                                    new PhysicalEntityRealization( placementSpot.x, placementSpot.y, direction, BULLET_DIAMETER ) ) ) ) );

    bullet = new OnDeathRemove( bullet );
      
    bullet.setVelocity( PVector.fromAngle( bullet.getRotation() ).setMag( BULLET_SPEED ) );  // shoot the asteroid forward using speed
    
    cooldownActive = COOLDOWN_SECONDS;
    
    gameObjects.add( bullet );
  }
}
