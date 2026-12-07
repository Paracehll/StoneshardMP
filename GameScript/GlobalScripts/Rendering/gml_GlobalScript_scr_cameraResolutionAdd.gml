function scr_cameraResolutionAdd(arg0, arg1, arg2)
{
    var _key = string(arg0) + "x" + string(arg1);
    var _data = -4;
    _data[0] = arg0;
    _data[1] = arg1;
    _data[2] = arg2;
    ds_map_add(global.resolutionsMap, _key, _data);
    ds_list_add(global.resolutionsOrderList, _key);
}
