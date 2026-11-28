function scr_glmap_getCoordWithoutLocation()
{
    function FreeTile(arg0, arg1)
    {
        var size = ds_map_size(global.locationMap);
        var key = ds_map_find_first(global.locationMap);
        
        for (var i = 0; i < size; i++)
        {
            var checkCoord = ds_map_find_value(global.locationMap, key);
            
            if (arg0 == checkCoord.x && arg1 == checkCoord.y)
                return false;
            
            key = ds_map_find_next(global.locationMap, key);
        }
        
        return true;
    }
    
    var rndX, rndY;
    
    do
    {
        rndX = irandom_range(2, global.worldWidth - 2);
        rndY = irandom_range(2, global.worldHeight - 2);
    }
    until (FreeTile(rndX, rndY));
    
    return new Vector2(rndX, rndY);
}
