


interface Command
{
  
}



enum CommandForShip implements Command
{
  FORWARD,
  BRAKE,
  TURN_LEFT,
  TURN_RIGHT
}



enum CommandForGame implements Command
{
  RETURN,
  QUIT,
  RESPAWN
}
