function scr_glmap_getLocationRoad(arg0)
{
    if (0 || global.playerGridX == -4)
        return undefined;
    
    var size = ds_map_size(global.locationMap);
    var key = ds_map_find_first(global.locationMap);
    var coordinate = undefined;
    var location;
    
    for (var i = 0; i < size; i++)
    {
        if (arg0 != ds_map_find_value(global.locationMap, key).name)
        {
            key = ds_map_find_next(global.locationMap, key);
        }
        else
        {
            location = ds_map_find_value(global.locationMap, key);
            continue;
        }
    }
    
    var conectors = [[0, -1], [1, 0], [-1, 0], [0, 1]];
    var coordinateArray = array_create();
    
    for (var i = 0; i < 4; i++)
    {
        if (array_get(array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, location.x, location.y), "Road"), UnknownEnum.Value_3), i))
        {
            var _xx = location.x + conectors[i][0];
            var _yy = location.y + conectors[i][1];
            
            if (array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, _xx, _yy), "Road"), UnknownEnum.Value_0) == "None")
                array_push(coordinateArray, new Vector2(_xx, _yy));
        }
    }
    
    size = array_length(coordinateArray);
    
    if (size > 0)
    {
        var rnd = irandom(size - 1);
        coordinate = coordinateArray[rnd];
    }
    else
    {
        coordinate = new Vector2(location.x, location.y);
    }
    
    return coordinate;
}

enum UnknownEnum
{
    Value_0,
    Value_3 = 3
}
