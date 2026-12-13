class Time {
  private float _present;
  private float _timeResolution;
  
  Time ( float timeResolution ) {
    this._timeResolution = timeResolution;
    this._present = 0;
  }
  
  public float query () {
    return this._present;
  }
  
  public void progress () {
    this._present += this._timeResolution;
  }
}
