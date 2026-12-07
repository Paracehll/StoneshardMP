function scr_cameraResolutionHigh(arg0 = global.resolution)
{
    return ds_list_find_index(global.resolutionsOrderList, arg0) >= ds_list_find_index(global.resolutionsOrderList, "1920x1080");
}
