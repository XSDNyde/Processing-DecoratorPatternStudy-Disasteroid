


class ShipRenderer extends DecoratorPhysicalEntity
{
  final color SHIP_COLOR_MAIN = color( 255, 0, 127 );
  final color SHIP_COLOR_SECOND = color( 127, 0, 255 );
  final color SHIP_COLOR_FLAME = color( 127, 127, 0 );
  final color SHIP_COLOR_FLAME_2 = color( 255, 127, 0 );
  final float SHIP_THRUSTER_VISIBILITY_PERCENT = 60;
  
  PImage sprite;
  
  
  ShipRenderer( PhysicalEntity e )
  {
    super( e );
    
    sprite = spritesLoaded[0];
  }
  
  
  @Override
  public void render()
  {
    push();
      translate( getPosition().x, getPosition().y );
      rotate( getRotation() );
      scale( getScale() );
      //strokeWeight( 5 );
      //stroke( SHIP_COLOR_MAIN );
      //fill( SHIP_COLOR_SECOND );
      float r = getDiameter()*0.5f;
      //triangle( r, 0, r*cos( PI*0.8 ), r*sin( PI*0.8 ), r*cos( PI*0.8 ), -r*sin( PI*0.8 ) );
      
      pushMatrix();
        rotate( HALF_PI );
        imageMode( CENTER );
        image( sprite, 0, 0 );
      popMatrix();
      
      // TODO: call showThruster()!
      if( e.containsMessage( EntityMessage.SHIP_SHOW_THRUSTER_FLAME ) && ( random( 100 ) < SHIP_THRUSTER_VISIBILITY_PERCENT ) )
      {
        strokeWeight( 2 );
        stroke( SHIP_COLOR_FLAME );
        fill( SHIP_COLOR_FLAME_2 );
        translate( r*cos( PI*0.8 )-getDiameter()*0.2f, 0 );
        r = getDiameter()*0.2f;
        triangle( -r, 0, -r*cos( PI*0.8 ), r*sin( PI*0.8 ), -r*cos( PI*0.8 ), -r*sin( PI*0.8 ) );
      }
      e.removeMessage( EntityMessage.SHIP_SHOW_THRUSTER_FLAME );
      
      if( containsMessage( EntityMessage.SHIP_SHOW_NOZZLE_FLASH ) )
      {
        strokeWeight( 2 );
        stroke( SHIP_COLOR_FLAME );
        fill( SHIP_COLOR_FLAME_2 );
        translate( -r*cos( PI*0.8 )+getDiameter()*0.2f, 0 );
        r = getDiameter()*0.08f;
        pushMatrix();
          translate( 0, r );
          triangle( r, 0, r*cos( PI*0.8 ), r*sin( PI*0.8 ), r*cos( PI*0.8 ), -r*sin( PI*0.8 ) );
        popMatrix();
        pushMatrix();
          translate( 0, -r );
          triangle( r, 0, r*cos( PI*0.8 ), r*sin( PI*0.8 ), r*cos( PI*0.8 ), -r*sin( PI*0.8 ) );
        popMatrix();
      }
      removeMessage( EntityMessage.SHIP_SHOW_NOZZLE_FLASH );
    pop();
  }
}
