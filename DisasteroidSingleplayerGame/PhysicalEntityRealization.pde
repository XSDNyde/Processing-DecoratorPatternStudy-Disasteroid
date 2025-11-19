


class PhysicalEntityRealization implements PhysicalEntity
{
  PVector position;
  PVector velocity;
  float velocityMaximum;
  PVector acceleration;
  float rotation;
  float scale;
  float diameter;
  
  Set<EntityMessage> messages;
  
  boolean alive;
  
  
  public PhysicalEntityRealization( float x, float y, float rotationRadians, float diameter )
  {
    this.position = new PVector( x, y );
    this.velocity = new PVector( 0, 0 );
    this.velocityMaximum = MAX_FLOAT;
    this.acceleration = new PVector();
    this.rotation = rotationRadians;
    this.scale = 1f;
    this.diameter = diameter;
    this.messages = new HashSet<>();
  }
  
  
  @Override
  public void update( float deltaTimeSeconds )
  {
    velocity.x += acceleration.x * deltaTimeSeconds;
    velocity.y += acceleration.y * deltaTimeSeconds;
    velocity.limit( velocityMaximum );
    //position.add( PVector.mult( velocity, deltaTimeSeconds ) );
    position.x += velocity.x * deltaTimeSeconds;
    position.y += velocity.y * deltaTimeSeconds;
    
    acceleration.set( 0, 0 );
  }
  
  
  private PVector getForwardNormalized()
  {
    return PVector.fromAngle( rotation );
  }
  
  
  @Override
  public void render()
  {
    push();
      translate( position.x, position.y );
      rotate( rotation );
      scale( scale );
      strokeWeight( 5 );
      stroke( 255 );
      //fill( GIZMO_FILL );
      noFill();
      circle( 0, 0, 10 );
      line( 0, 0, diameter*0.5, 0 );
      circle( 0, 0, diameter );
    pop();
  }
  
  
  @Override
  public void renderGizmo()
  {
    push();
      translate( position.x, position.y );
      rotate( rotation );
      scale( scale );
      strokeWeight( GIZMO_STROKE_WEIGHT );
      stroke( GIZMO_STROKE );
      //fill( GIZMO_FILL );
      noFill();
      circle( 0, 0, 10 );
      line( 0, 0, diameter*0.5, 0 );
      circle( 0, 0, diameter );
    pop();
  }
  
  
  public void setPosition( PVector position ) { this.position.set( position ); }
  public void setPosition( float pX, float pY ) { this.position.set( pX, pY ); }
  public void setVelocity( PVector velocity ) { this.velocity.set( velocity ); }
  public void setVelocity( float vX, float vY ) { this.velocity.set( vX, vY ); }
  public void setVelocityMaximum( float velocityMaximum ) { this.velocityMaximum = velocityMaximum; }
  public void addAcceleration( PVector acceleration ) { this.acceleration.set( acceleration ); }
  public void addAcceleration( float aX, float aY ) { this.acceleration.set( aX, aY ); }
  public void setRotation( float rotation ) { this.rotation = rotation; }
  public void setScale( float scale ) { this.scale = scale; }
  public void setDiameter( float diameter ) { this.diameter = diameter; }
  public PVector getPosition() { return position.copy(); }
  public PVector getVelocity() { return velocity.copy(); }
  public float getRotation() { return rotation; }
  public float getScale() { return scale; }
  public float getDiameter() { return diameter; }
  
  public void die() { this.addMessage( EntityMessage.DIED ); }
  
  public void addMessage( EntityMessage eM ) { messages.add( eM ); }
  public void removeMessage( EntityMessage eM ) { messages.remove( eM ); }
  public boolean containsMessage( EntityMessage eM ) { return messages.contains( eM ); }
}
