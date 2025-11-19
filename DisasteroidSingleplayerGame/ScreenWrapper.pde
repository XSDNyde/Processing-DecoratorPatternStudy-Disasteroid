/* Decorates an Entity with the ability to wrap around
   when leaving the edge of a map */


class ScreenWrapper extends DecoratorPhysicalEntity
{
  ScreenWrapper( PhysicalEntity gO )
  {
    super( gO );
  }
  
  
  @Override
  public void update( float deltaTimeSeconds )
  {
    super.update( deltaTimeSeconds );
    
    float mapWidth = width;
    float mapHeight = height;
    
    float borderWest =  -mapWidth*0.5f;
    float borderEast =   mapWidth*0.5f;
    float borderNorth = -mapHeight*0.5f;
    float borderSouth =  mapHeight*0.5f;
    
    PVector gOPosition = getPosition();
    
    if( gOPosition.x < borderWest )
      gOPosition.x += mapWidth;
    else if ( gOPosition.x > borderEast )
      gOPosition.x -= mapWidth;
    if( gOPosition.y < borderNorth )
      gOPosition.y += mapHeight;
    else if ( gOPosition.y > borderSouth )
      gOPosition.y -= mapHeight;
      
    setPosition( gOPosition );
  }
  
  
  @Override
  public void render()
  {
    super.render();
    
    float mapWidth = width;
    float mapHeight = height;
    
    float borderWest =  -mapWidth*0.5f;
    float borderEast =   mapWidth*0.5f;
    float borderNorth = -mapHeight*0.5f;
    float borderSouth =  mapHeight*0.5f;
    
    PVector pos = getPosition();
    float r = getDiameter() * 0.5f;
    
    if ( abs( pos.x - borderWest ) < r )
    {
      setPosition( pos.x + mapWidth, pos.y );
      super.render();
      
      if ( abs( pos.y - borderNorth ) < r )
      {
        setPosition( pos.x, pos.y + mapHeight );
        super.render();
        setPosition( pos.x + mapWidth, pos.y + mapHeight );
        super.render();
      }
      else if ( abs( pos.y - borderSouth ) < r )
      {
        setPosition( pos.x, pos.y - mapHeight );
        super.render();
        setPosition( pos.x + mapWidth, pos.y - mapHeight );
        super.render();
      }
    }
    else if ( abs( pos.x - borderEast ) < r )
    {
      setPosition( pos.x - mapWidth, pos.y );
      super.render();
      
      if ( abs( pos.y - borderNorth ) < r )
      {
        setPosition( pos.x, pos.y + mapHeight );
        super.render();
        setPosition( pos.x - mapWidth, pos.y + mapHeight );
        super.render();
      }
      else if ( abs( pos.y - borderSouth ) < r )
      {
        setPosition( pos.x, pos.y - mapHeight );
        super.render();
        setPosition( pos.x - mapWidth, pos.y - mapHeight );
        super.render();
      }
    }
    if ( abs( pos.y - borderNorth ) < r )
    {
      setPosition( pos.x, pos.y + mapHeight );
      super.render();
    }
    else if ( abs( pos.y - borderSouth ) < r )
    {
      setPosition( pos.x, pos.y - mapHeight );
      super.render();
    }
    
    setPosition( pos );  // reset to previously stored position
  }
}
