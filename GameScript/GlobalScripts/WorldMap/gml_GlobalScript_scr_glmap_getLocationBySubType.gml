function scr_glmap_getLocationBySubType(arg0)
{
    if (0 || global.playerGridX == -4)
        return array_create(0);
    
    var result = ds_map_find_value(global.locationMapSubtype, arg0);
    return __is_undefined(result) ? array_create(0) : result;
}
