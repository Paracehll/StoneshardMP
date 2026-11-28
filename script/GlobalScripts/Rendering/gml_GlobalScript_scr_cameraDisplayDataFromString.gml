function scr_cameraDisplayDataFromString(arg0)
{
    var _displayDataStringPartsArray = string_split_custom(arg0, "|");
    var _displayDataStringPartsArrayLength = array_length(_displayDataStringPartsArray);
    var _displayData = [-1, -100000, -100000, -100000, -100000];
    
    if (_displayDataStringPartsArrayLength >= 1)
        _displayData[0] = string_to_real(_displayDataStringPartsArray[0], -1);
    
    if (_displayDataStringPartsArrayLength >= 2)
    {
        var _positionPartsArray = string_split_custom(_displayDataStringPartsArray[1], ",");
        var _positionPartsArrayLength = array_length(_positionPartsArray);
        
        if (_positionPartsArrayLength == 2)
        {
            _displayData[1] = string_to_real(_positionPartsArray[0], -100000);
            _displayData[2] = string_to_real(_positionPartsArray[1], -100000);
        }
    }
    
    if (_displayDataStringPartsArrayLength >= 3)
    {
        var _sizePartsArray = string_split_custom(_displayDataStringPartsArray[2], "x");
        var _sizePartsArrayLength = array_length(_sizePartsArray);
        
        if (_sizePartsArrayLength == 2)
        {
            _displayData[3] = string_to_real(_sizePartsArray[0], -100000);
            _displayData[4] = string_to_real(_sizePartsArray[1], -100000);
        }
    }
    
    return _displayData;
}
