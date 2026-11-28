function scr_locationRoomEntityContainersInstanceCreate(arg0)
{
    var _containerID = -4;
    var _x = ds_map_find_value_ext(arg0, "x", -1);
    var _y = ds_map_find_value_ext(arg0, "y", -1);
    var _objectName = ds_map_find_value_ext(arg0, "object_name", "N/A");
    var _objectIndex = __asset_get_index(_objectName);
    
    if (_objectIndex != -1)
        _containerID = instance_create_depth(_x, _y, 0, _objectIndex);
    
    return _containerID;
}
