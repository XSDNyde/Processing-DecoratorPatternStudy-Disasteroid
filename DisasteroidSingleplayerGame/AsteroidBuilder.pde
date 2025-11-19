


class AsteroidBuilder
{
  PhysicalEntity avoidedTarget;
  PVector mapLeftTop;
  PVector mapRightBottom;
  
  
  AsteroidBuilder( PhysicalEntity avoidedTarget, PVector mapLeftTop, PVector mapRightBottom )
  {
    this.avoidedTarget = avoidedTarget;
    this.mapLeftTop = mapLeftTop;
    this.mapRightBottom = mapRightBottom;
  }
  
  
  PhysicalEntity spawnRandom( AsteroidSize size, AsteroidSpeed speed )
  {
    PVector placementSpot = new PVector();
    while ( placementSpot.set( random( mapLeftTop.x, mapRightBottom.x ), random( mapLeftTop.y, mapRightBottom.y ) ).dist( avoidedTarget.getPosition() ) < size.get() + avoidedTarget.getDiameter() )
      ;
    
    return create( size, speed.get(), placementSpot, random( TWO_PI ) );
  }
  
  
  PhysicalEntity spawnAt( PhysicalEntity e, AsteroidSize size, AsteroidSpeed speed )
  {
    return create( size, speed.get(), e.getPosition(), e.getVelocity().heading() );
  }
  
  
  PhysicalEntity spawnAtFacing90( PhysicalEntity e, AsteroidSize size, AsteroidSpeed speed )
  {
    return create( size, speed.get(), e.getPosition(), e.getVelocity().heading()+(random(100)<50?HALF_PI:-HALF_PI) );
  }
  
  
  private PhysicalEntity create( AsteroidSize size, float speed, PVector placementSpot, float direction )
  {
    PhysicalEntity asteroid = new ColliderCircle( collidersAsteroids, 
                                new ScreenWrapper( 
                                  new PhysicalEntityRealization( placementSpot.x, placementSpot.y, direction, size.get() ) ) );
                                    
    if ( size == AsteroidSize.MEDIUM )
    {
      asteroid = new OnDeathConsume( ( a ) -> gameObjectsToBeAdded.add( asteroidBuilder.spawnAt( a, AsteroidSize.SMALL, AsteroidSpeed.FAST ) ), asteroid );
      asteroid = new OnDeathConsume( ( a ) -> gameObjectsToBeAdded.add( asteroidBuilder.spawnAtFacing90( a, AsteroidSize.SMALL, AsteroidSpeed.FAST ) ), asteroid );
    }
    if ( size == AsteroidSize.LARGE )
    {
      asteroid = new OnDeathConsume( ( a ) -> gameObjectsToBeAdded.add( asteroidBuilder.spawnAt( a, AsteroidSize.MEDIUM, AsteroidSpeed.MEDIUM ) ), asteroid );
      asteroid = new OnDeathConsume( ( a ) -> gameObjectsToBeAdded.add( asteroidBuilder.spawnAtFacing90( a, AsteroidSize.MEDIUM, AsteroidSpeed.MEDIUM ) ), asteroid );
    }
    
    asteroid = new OnDeathRemove( asteroid );
      
    asteroid.setVelocity( PVector.fromAngle( asteroid.getRotation() ).setMag( speed ) );  // shoot the asteroid forward using speed
    
    return asteroid;
  }
}


public enum AsteroidSize
{
  SMALL( 50f ),
  MEDIUM( 100f ),
  LARGE( 150 );
  float diameter;
  AsteroidSize( float diameter ) { this.diameter = diameter; }
  float get() { return diameter; }
}


public enum AsteroidSpeed
{
  SLOW( 50f ),
  MEDIUM( 100f ),
  FAST( 150f );
  float speed;
  AsteroidSpeed( float speed ) { this.speed = speed; }
  float get() { return speed; }
}
