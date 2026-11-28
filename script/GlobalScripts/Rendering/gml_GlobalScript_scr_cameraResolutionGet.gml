function scr_cameraResolutionGet(arg0 = global.resolution)
{
    return ds_map_find_value(global.resolutionsMap, arg0);
}
