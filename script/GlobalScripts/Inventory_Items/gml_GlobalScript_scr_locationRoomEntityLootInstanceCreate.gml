function scr_locationRoomEntityLootInstanceCreate(arg0)
{
    var _x = ds_map_find_value_ext(arg0, "x", -1);
    var _y = ds_map_find_value_ext(arg0, "y", -1);
    var _objectName = ds_map_find_value_ext(arg0, "object_name", "N/A");
    var _objectIndex = __asset_get_index(_objectName);
    var _lootID = -4;
    
    if (_objectIndex == -1)
        _lootID = scr_weapon_loot(_objectName, _x, _y, 100);
    else
        _lootID = scr_loot(_objectIndex, _x, _y, 100, _objectIndex != 4439);
    
    return _lootID;
}
