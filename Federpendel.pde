void setup() {
    float timeResolution = 1;
    Time time = new Time( timeResolution );
    Universe universe = new Universe( time );
    
    universe.addStellarObject( 
      new StellarObject( "Earth", 9.81 ), 
      new StellarObject( "Moon", 1.625 ), 
      new StellarObject( "Mars", 3.721 ), 
      new StellarObject( "Jupiter", 24.79 ) 
    );
    
    
    // TODO remove demo code
    Debug.printLn( "The universe starts at t=" + universe.getTime().now() );
    
    universe.getTime().advance(4);
    Debug.printLn( "Time has advanced to t=" + universe.getTime().now() );
    
    StellarObject moon = universe.getStellarObject( "Moon" );
    Debug.printLn( "Gravitational acceleration on the moon is " + moon.getGravitationalAccelleration() );
}
