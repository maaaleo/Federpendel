class Universe {
  private Time _time;
  private ArrayList<StellarObject> _stellarObjects;
  
  Universe ( Time time, ArrayList<StellarObject> stellarObjects ) {
    this._time = time;
    this._stellarObjects = stellarObjects;
  }
  
  Universe ( Time time ) {
    this( time, new ArrayList<StellarObject>() );
  }
  
  public Time getTime () {
    return this._time;
  }
  
  // StellarObject... varargs ist ein Array
  public Universe addStellarObject ( StellarObject... stellarObjects ) {
    this._stellarObjects.addAll( java.util.Arrays.asList( stellarObjects ) );
    return this;
  }
  
  // TODO remove?
  public Universe addStellarObject ( ArrayList<StellarObject> stellarObjects ) {
    this._stellarObjects.addAll( stellarObjects );
    return this;
  }
  
  public StellarObject getStellarObject ( String name ) {
    StellarObject matchingStellarObject;
    
    // Searches for a stellar object by name. Returns an Optional<StellarObject> wrapper.
    java.util.Optional<StellarObject> match = this._stellarObjects
      .stream()
      .filter( stellarObject -> stellarObject.getName() == name )
      .findFirst();
      
    // Checks the Optional<StellarObject> wrapper if a matching stellar object exists. 
    // Extracts the object or throws an error if none was found.
    if ( match.isPresent() ) {
      matchingStellarObject = match.get();
    } else {
      throw new RuntimeException( "Stellar object with name '" + name + "' does not exist." );
    }
    
    return matchingStellarObject;
  }
}
