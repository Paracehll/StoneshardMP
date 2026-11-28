function scr_glmap_setAmbushChance(arg0, arg1, arg2, arg3 = 0)
{
    var startCoord = new Vector2(arg0, arg1);
    var _y = -arg2;
    
    while (_y <= arg2)
    {
        var _x = -arg2;
        
        while (_x <= arg2)
        {
            var newX = arg0 + _x;
            var newY = arg1 + _y;
            
            if (newX < 0 || newX > (global.worldWidth - 1) || newY < 0 || newY > (global.worldHeight - 1))
            {
            }
            else
            {
                var ambushChance = ds_map_find_value(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "AmbushChance");
                ambushChance = ambushChance + arg3;
                ambushChance = clamp(ambushChance, 0, 100);
                ds_map_set(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "AmbushChance", ambushChance);
            }
            
            _x++;
        }
        
        _y++;
    }
}
