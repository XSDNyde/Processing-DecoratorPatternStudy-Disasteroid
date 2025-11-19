


class RendererBullet extends DecoratorPhysicalEntity
{
  final color SHIP_COLOR_MAIN = color( 255, 0, 127 );
  final color SHIP_COLOR_SECOND = color( 127, 0, 255 );
  final color SHIP_COLOR_FLAME = color( 127, 127, 0 );
  final color SHIP_COLOR_FLAME_2 = color( 255, 127, 0 );
  final float SHIP_THRUSTER_VISIBILITY_PERCENT = 60;
  
  PImage sprite;
  
  
  RendererBullet( PhysicalEntity e )
  {
    super( e );
    
    sprite = spritesLoaded[1];
  }
  
  
  @Override
  public void render()
  {
    push();
      translate( getPosition().x, getPosition().y );
      rotate( getRotation() );
      scale( getScale() );
      
      float r = getDiameter();
      
      pushMatrix();
        rotate( HALF_PI );
        imageMode( CENTER );
        image( sprite, 0, 0, r*0.5f, r );
      popMatrix();
      
    pop();
  }
}
