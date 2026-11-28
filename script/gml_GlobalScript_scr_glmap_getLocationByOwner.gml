function scr_glmap_getLocationByOwner(arg0)
{
    var _array = [];
    
    if (!(0 || global.playerGridX == -4))
    {
        var _worldWidth = global.worldWidth;
        var _worldHeight = global.worldHeight;
        
        for (var _x = 0; _x < _worldWidth; _x++)
        {
            for (var _y = 0; _y < _worldHeight; _y++)
            {
                if (scr_globaltile_get("Owner", _x, _y, "N/A") == arg0)
                    array_push(_array, _x, _y);
            }
        }
    }
    
    return _array;
}
