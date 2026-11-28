function scr_glmap_getRawIndex(arg0, arg1, arg2, arg3, arg4 = false)
{
    arg0 = clamp(arg0, 1, global.worldWidth - 2);
    arg1 = clamp(arg1, 1, global.worldHeight - 2);
    var rawIndex = 0;
    
    function bitValue(arg0, arg1, arg2)
    {
        var result;
        
        switch (arg1)
        {
            case "Water":
                result = array_get(ds_map_find_value(arg0, arg1), UnknownEnum.Value_0) == arg2;
                break;
            
            case "Road":
                result = array_get(ds_map_find_value(arg0, arg1), UnknownEnum.Value_0) != arg2;
                break;
            
            default:
                result = ds_map_find_value(arg0, arg1) == arg2;
                break;
        }
        
        return result;
    }
    
    var east_tile = 0;
    
    if (arg4)
    {
        var north_west_tile = bitValue(ds_grid_get(global.terrainGrid, arg0 - 1, arg1 - 1), arg2, arg3);
        var north_tile = bitValue(ds_grid_get(global.terrainGrid, arg0, arg1 - 1), arg2, arg3);
        var north_east_tile = bitValue(ds_grid_get(global.terrainGrid, arg0 + 1, arg1 - 1), arg2, arg3);
        var west_tile = bitValue(ds_grid_get(global.terrainGrid, arg0 - 1, arg1), arg2, arg3);
        east_tile = bitValue(ds_grid_get(global.terrainGrid, arg0 + 1, arg1), arg2, arg3);
        var south_west_tile = bitValue(ds_grid_get(global.terrainGrid, arg0 - 1, arg1 + 1), arg2, arg3);
        var south_tile = bitValue(ds_grid_get(global.terrainGrid, arg0, arg1 + 1), arg2, arg3);
        var south_east_tile = bitValue(ds_grid_get(global.terrainGrid, arg0 + 1, arg1 + 1), arg2, arg3);
        rawIndex = north_west_tile + (2 * north_tile) + (4 * north_east_tile) + (8 * west_tile) + (16 * east_tile) + (32 * south_west_tile) + (64 * south_tile) + (128 * south_east_tile);
    }
    else
    {
        var north_tile = bitValue(ds_grid_get(global.terrainGrid, arg0, arg1 - 1), arg2, arg3);
        var west_tile = bitValue(ds_grid_get(global.terrainGrid, arg0 - 1, arg1), arg2, arg3);
        east_tile = bitValue(ds_grid_get(global.terrainGrid, arg0 + 1, arg1), arg2, arg3);
        var south_tile = bitValue(ds_grid_get(global.terrainGrid, arg0, arg1 + 1), arg2, arg3);
        
        switch (arg2)
        {
            case "Road":
                north_tile = north_tile && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Road"), UnknownEnum.Value_1);
                west_tile = west_tile && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Road"), UnknownEnum.Value_2);
                east_tile = east_tile && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 + 1, arg1), "Road"), UnknownEnum.Value_2);
                south_tile = south_tile && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 + 1), "Road"), UnknownEnum.Value_1);
                break;
            
            case "Water":
                north_tile = north_tile && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Water"), UnknownEnum.Value_1);
                west_tile = west_tile && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Water"), UnknownEnum.Value_2);
                east_tile = east_tile && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0 + 1, arg1), "Water"), UnknownEnum.Value_2);
                south_tile = south_tile && array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1 + 1), "Water"), UnknownEnum.Value_1);
                break;
        }
        
        rawIndex = north_tile + (2 * west_tile) + (4 * east_tile) + (8 * south_tile);
    }
    
    return rawIndex;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
