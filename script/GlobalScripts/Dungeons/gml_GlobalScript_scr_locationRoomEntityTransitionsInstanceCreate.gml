function scr_locationRoomEntityTransitionsInstanceCreate(arg0)
{
    var _x = ds_map_find_value_ext(arg0, "x", -1);
    var _y = ds_map_find_value_ext(arg0, "y", -1);
    var _objectName = ds_map_find_value_ext(arg0, "object_name", "N/A");
    var _objectIndex = __asset_get_index(_objectName);
    var _transitionID = -4;
    
    if (_objectIndex != -1)
        _transitionID = instance_create_depth(_x, _y, 0, _objectIndex);
    
    return _transitionID;
}
