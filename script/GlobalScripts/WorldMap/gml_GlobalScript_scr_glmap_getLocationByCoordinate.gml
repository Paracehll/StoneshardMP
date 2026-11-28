function scr_glmap_getLocationByCoordinate(arg0, arg1)
{
    if (0 || global.playerGridX == -4)
        return undefined;
    
    var key = string(arg0) + "_" + string(arg1);
    return ds_map_find_value(global.locationMap, key);
}
