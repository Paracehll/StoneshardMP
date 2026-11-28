function scr_glmap_setWildernessSettlement(arg0, arg1, arg2, arg3 = 0, arg4 = "None")
{
    var startCoord = new Vector2(arg0, arg1);
    
    for (var _y = arg2; _y > -arg2; _y--)
    {
        for (var _x = arg2; _x > -arg2; _x--)
        {
            var newX = arg0 + _x;
            var newY = arg1 + _y;
            
            if (_x == 0 && _y == 0)
            {
                ds_map_set(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "Wilderness", 0);
            }
            else if (newX < 0 || newX > (global.worldWidth - 1) || newY < 0 || newY > (global.worldHeight - 1))
            {
            }
            else
            {
                var distance = round(scr_glmap_getDistance(startCoord, new Vector2(newX, newY)));
                var wilderness = ds_map_find_value(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "Wilderness");
                wilderness -= clamp(round(20 * (6 - distance)), 0, 100);
                wilderness += arg3;
                wilderness = clamp(wilderness, 0, 100);
                ds_map_set(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "Wilderness", wilderness);
                var _tileOwner = scr_globaltile_get("Owner", newX, newY, "None");
                
                if (arg4 != "None" && _tileOwner == "None" && distance < 5)
                {
                    ds_map_set(ds_grid_get(global.terrainGrid, newX, newY), "Owner", arg4);
                    ds_map_set(ds_grid_get(global.terrainGrid, newX, newY), "OwnerCoord", startCoord);
                }
            }
        }
    }
}

function scr_glmap_setWildernessSattelite(arg0, arg1, arg2, arg3 = 0)
{
    var startCoord = new Vector2(arg0, arg1);
    
    for (var _y = arg2; _y > -arg2; _y--)
    {
        for (var _x = arg2; _x > -arg2; _x--)
        {
            var newX = arg0 + _x;
            var newY = arg1 + _y;
            
            if (_x == 0 && _y == 0)
            {
                ds_map_set(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "Wilderness", 0);
            }
            else if (newX < 0 || newX > (global.worldWidth - 1) || newY < 0 || newY > (global.worldHeight - 1))
            {
            }
            else
            {
                var distance = round(scr_glmap_getDistance(startCoord, new Vector2(newX, newY)));
                var wilderness = ds_map_find_value(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "Wilderness");
                wilderness -= clamp(round(10 * (4 - distance)), 0, 100);
                wilderness += arg3;
                wilderness = clamp(wilderness, 0, 100);
                ds_map_set(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "Wilderness", wilderness);
            }
        }
    }
}

function scr_glmap_setWildernessArea(arg0, arg1, arg2, arg3)
{
    var startCoord = new Vector2(arg0, arg1);
    
    for (var _y = arg2; _y > -arg2; _y--)
    {
        for (var _x = arg2; _x > -arg2; _x--)
        {
            if (_x != arg0 && _y != arg1)
            {
                var newX = arg0 + _x;
                var newY = arg1 + _y;
                
                if (newX < 0 || newX > (global.worldWidth - 1) || newY < 0 || newY > (global.worldHeight - 1))
                {
                }
                else
                {
                    var wilderness = ds_map_find_value(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "Wilderness");
                    wilderness += arg3;
                    wilderness = clamp(wilderness, 0, 100);
                    ds_map_set(ds_map_find_value(ds_grid_get(global.terrainGrid, newX, newY), "SpawnerSettings"), "Wilderness", wilderness);
                }
            }
        }
    }
}
