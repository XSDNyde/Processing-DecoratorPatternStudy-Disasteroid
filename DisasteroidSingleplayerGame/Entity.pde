


interface Entity
{
  public void update( float deltaTimeSeconds );
  public void render();
  public void renderGizmo();
  
  public void die();
  
  // messaging system for intra-Entity information
  public void addMessage( EntityMessage eM );
  public void removeMessage( EntityMessage eM );
  public boolean containsMessage( EntityMessage eM );
  
  
  static enum EntityMessage
  {
    DIED,
    SHIP_SHOW_THRUSTER_FLAME,
    SHIP_SHOW_NOZZLE_FLASH,
  }
}
