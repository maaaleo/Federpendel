class Time {
  private float _now;
  private float _timeResolution;
  
  Time ( float timeResolution ) {
    this._timeResolution = timeResolution;
    this._now = 0;
  }
  
  public float now () {
    return this._now;
  }
  
  public void advance () {
    this._now += this._timeResolution;
  }
  
  public void advance ( float advanceBy ) throws TimeException {
    float steps = advanceBy / this._timeResolution;
    if ( steps == (int) steps ) {
      this._now += steps * this._timeResolution;
    } else {
      throw new TimeException( "advanceBy: Invalid argument value. Time must be advanced by a multiple of the time resolution (" + this._timeResolution + "), but it is not (advanceBy = " + advanceBy + ")." );
    }
    
  }
}
