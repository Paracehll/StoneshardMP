function scr_glmap_getLocationsCount()
{
    var _count = 0;
    
    for (var _x = 0; _x < global.worldWidth; _x++)
    {
        for (var _y = 0; _y < global.worldHeight; _y++)
        {
            if (scr_globaltile_get("Type", _x, _y, "N/A") != "Wild")
                _count++;
        }
    }
    
    return _count;
}
