import java.util.Set;
import java.util.HashSet;
import static java.awt.event.KeyEvent.*;


KeyBindings keyBindings = new KeyBindings();


void keyPressed( KeyEvent k )
{
  keyBindings.pressed( k.getKeyCode() );
}



void keyReleased( KeyEvent k )
{
  keyBindings.released( k.getKeyCode() );
}



public class KeyBindings
{
  Set<Integer> keysPressed;
  
  
  void callActive()
  {
    if ( keysPressed.contains( VK_W ) ||  keysPressed.contains( VK_UP ) )
      playerControl.accelerateForward();
    if ( keysPressed.contains( VK_S ) ||  keysPressed.contains( VK_DOWN ) )
      playerControl.brake();
    if ( keysPressed.contains( VK_A ) ||  keysPressed.contains( VK_LEFT ) )
      playerControl.turnLeft();
    if ( keysPressed.contains( VK_D ) ||  keysPressed.contains( VK_RIGHT ) )
      playerControl.turnRight();
    if ( keysPressed.contains( VK_SPACE ) ||  keysPressed.contains( VK_CONTROL ) )
      playerWeapon.fire();
  }
  
  
  KeyBindings()
  {
    keysPressed = new HashSet<>();
    
    registerMethod( "pre", this );
  }
  
  
  void pressed( int keyCode )
  {
    keysPressed.add( keyCode );
  }
  
  
  void released( int keyCode )
  {
    keysPressed.remove( keyCode );
  }
  
  
  void pre()
  {
    callActive();
  }
}
