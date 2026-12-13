class StellarObject {
  private String _label;
  private float _g;
  
  StellarObject ( String label, float gravitationalAccelleration ) {
    this._label = label;
    this._g = gravitationalAccelleration;
  }
  
  public String getName () {
    return this._label;
  }
  
  public float getGravitationalAccelleration () {
    return this._g;
  }
  
}
