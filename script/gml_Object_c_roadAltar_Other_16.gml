if (candlesScan)
{
    var _ownerX = x;
    var _ownerY = y;
    var _ownerID = id;
    var _ownerDepth = depth - 1;
    var _candlesArray = [];
    
    with (o_candlefire)
    {
        if (owner == -4 && point_distance(x, y, _ownerX, _ownerY) <= 78)
        {
            owner = _ownerID;
            depth = _ownerDepth;
            array_push(_candlesArray, id);
        }
    }
    
    candlesArray = _candlesArray;
    candlesArrayLength = array_length(candlesArray);
    candlesScan = false;
}

if (candlesArrayLength > 0)
{
    var _visible = is_execute;
    
    for (var _i = 0; _i < candlesArrayLength; _i++)
    {
        with (candlesArray[_i])
        {
            visible = _visible;
            light.visible = _visible;
        }
    }
}
