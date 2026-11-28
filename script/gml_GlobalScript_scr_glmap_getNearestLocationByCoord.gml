function scr_glmap_getNearestLocationByCoord(arg0, arg1, arg2, arg3, arg4 = 0, arg5 = infinity)
{
    var _locationArray = scr_glmap_getLocationBySubType(arg2);
    var _count = array_length(_locationArray);
    var _result = undefined;
    var i = _count - 1;
    
    while (i >= 0)
    {
        var _loc = _locationArray[i];
        var _locX = _loc.x;
        var _locY = _loc.y;
        var _tileBiome = scr_globaltile_get("Biome", _locX, _locY, "N/A");
        
        if (_tileBiome == arg3)
        {
            var _distance = point_distance(arg0, arg1, _locX, _locY);
            
            if (_distance > arg4 && _distance < arg5)
            {
                arg5 = _distance;
                _result = _loc;
            }
        }
        
        i--;
    }
    
    return _result;
}
