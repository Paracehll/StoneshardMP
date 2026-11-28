function scr_cameraDisplayNearest(arg0, arg1, arg2, arg3)
{
    var _displaysDataArray = scr_cameraDisplaysData();
    var _displaysDataArrayLength = array_length(_displaysDataArray);
    var _displayData = -4;
    
    if (_displaysDataArrayLength > 1)
    {
        var _centerX = arg0 + (arg2 / 2);
        var _centerY = arg1 + (arg3 / 2);
        var _displayDistance = -4;
        
        for (var _i = 0; _i < _displaysDataArrayLength; _i++)
        {
            var _data = _displaysDataArray[_i];
            var _distance = point_distance(_centerX, _centerY, _data[1] + (_data[3] / 2), _data[2] + (_data[4] / 2));
            
            if (_displayDistance == -4 || _displayDistance > _distance)
            {
                _displayData = _data;
                _displayDistance = _distance;
            }
        }
    }
    else
    {
        _displayData = _displaysDataArray[0];
    }
    
    return _displayData;
}
