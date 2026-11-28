function scr_cameraDisplayExists(arg0)
{
    var _displayNumber = arg0[0];
    var _displaysDataArray = scr_cameraDisplaysData();
    var _displaysDataArrayLength = array_length(_displaysDataArray);
    var _exists = false;
    
    if (_displayNumber >= 0 && (_displayNumber + 1) <= _displaysDataArrayLength)
        _exists = scr_cameraDisplayDataToString(arg0) == scr_cameraDisplayDataToString(_displaysDataArray[_displayNumber]);
    
    return _exists;
}
