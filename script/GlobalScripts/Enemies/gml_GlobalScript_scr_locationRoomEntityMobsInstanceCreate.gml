function scr_locationRoomEntityMobsInstanceCreate(arg0)
{
    var _x = ds_map_find_value_ext(arg0, "x", -1);
    var _y = ds_map_find_value_ext(arg0, "y", -1);
    var _objectName = ds_map_find_value_ext(arg0, "object_name", "N/A");
    var _objectIndex = __asset_get_index(_objectName);
    var _mobID = -4;
    
    if (_objectIndex != -1)
        _mobID = scr_enemy_create(_x, _y, _objectIndex, false, false);
    
    return _mobID;
}
