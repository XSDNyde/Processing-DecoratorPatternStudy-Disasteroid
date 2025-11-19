import java.util.List;

final int VERSION_MAIN = 0;
final int VERSION_SUB = 6;
final String VERSION = VERSION_MAIN+"."+nf( VERSION_SUB, 2 );

final boolean GIZMOS_DRAW = false;
final float GIZMO_STROKE_WEIGHT = 1f;
final color GIZMO_STROKE = color( 255, 0, 255 );
final color GIZMO_FILL = color( 255, 0, 255 );

List<Entity> gameObjects, gameObjectsToBeRemoved, gameObjectsToBeAdded;
ShipControl playerControl;
Weapon playerWeapon;
long dT, then, now;

List<Collider> collidersShip, collidersProjectiles, collidersAsteroids;
AsteroidBuilder asteroidBuilder;

PImage[] spritesLoaded;

void setup()
{
  size( 1600, 900 );
  surface.setTitle( "DISASTEROID - [V."+VERSION+"]" );
  
  spritesLoaded = new PImage[] {
                    loadImage( "sprites/ship4.png" ).get( 0, 0, 96, 96 ),
                    loadImage( "sprites/bullet.png" ),
  };
  
  collidersShip = new ArrayList<>();
  collidersAsteroids = new ArrayList<>();
  collidersProjectiles = new ArrayList<>();
  
  gameObjects = new ArrayList<>();
  gameObjectsToBeRemoved = new ArrayList<>();
  gameObjectsToBeAdded = new ArrayList<>();
  
  gameObjects.add( new OnDeathRemove(
                     new ColliderCircle( collidersShip, 
                       new ScreenWrapper(
                         new ShipRenderer(
                           playerWeapon = new WeaponMachinegun(
                             playerControl = new ShipControl(
                               new PhysicalEntityRealization( 0, 0, random( TWO_PI ), 100f ) ) ) ) ) ) ) );
                           
  asteroidBuilder = new AsteroidBuilder( playerControl, new PVector( -width/2, -height/2 ), new PVector( width/2, height/2 ) );
  gameObjects.add( asteroidBuilder.spawnRandom( AsteroidSize.SMALL, AsteroidSpeed.FAST ) );
  gameObjects.add( asteroidBuilder.spawnRandom( AsteroidSize.SMALL, AsteroidSpeed.FAST ) ); //<>//
  gameObjects.add( asteroidBuilder.spawnRandom( AsteroidSize.SMALL, AsteroidSpeed.FAST ) );
  gameObjects.add( asteroidBuilder.spawnRandom( AsteroidSize.MEDIUM, AsteroidSpeed.MEDIUM ) );
  gameObjects.add( asteroidBuilder.spawnRandom( AsteroidSize.MEDIUM, AsteroidSpeed.MEDIUM ) );
  gameObjects.add( asteroidBuilder.spawnRandom( AsteroidSize.LARGE, AsteroidSpeed.SLOW ) );
  
  then = millis();
}



void draw()
{
  now = millis();
  dT = now - then;
  then = now;
  // INPUT PASS
  
  // UPDATE PASS
  for ( var gO : gameObjects )
    gO.update( dT * 0.001f );  // turn milliseconds to seconds
    
  for ( var s : collidersShip )
    for ( var a : collidersAsteroids )
      s.handleCollision( a );
      
  for ( var p : collidersProjectiles )
    for ( var a : collidersAsteroids )
      p.handleCollision( a );
      
  gameObjects.removeAll( gameObjectsToBeRemoved );
  gameObjectsToBeRemoved.clear();
  gameObjects.addAll( gameObjectsToBeAdded );
  gameObjectsToBeAdded.clear();
  
  // CAMERA PASS
  translate( width/2, height/2 );
  
  // RENDER PASS
  background( color( 15, 63, 63 ) );
  
  for ( var gO : gameObjects )
    gO.render();
      
  if ( GIZMOS_DRAW )
    for ( var gO : gameObjects )
      gO.renderGizmo();
}
