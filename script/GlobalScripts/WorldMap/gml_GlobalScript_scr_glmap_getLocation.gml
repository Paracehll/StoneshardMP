function scr_glmap_getLocation(arg0)
{
    if (0 || global.playerGridX == -4)
        return undefined;
    
    return ds_map_find_value(global.locationMapName, arg0);
}
