function scr_locationRoomEntityLootSaveDataGet(arg0 = id)
{
    var _lootDataMap = __dsDebuggerMapCreate();
    
    with (arg0)
    {
        if (roomEntityType != "static")
        {
            ds_map_add(_lootDataMap, "object_name", (object_index == o_weapon_loot) ? ds_map_find_value_ext(data, "idName", "N/A") : object_get_name(object_index));
            ds_map_add(_lootDataMap, "x", x);
            ds_map_add(_lootDataMap, "y", y);
            ds_map_add(_lootDataMap, "update_depth", update_depth);
            ds_map_add(_lootDataMap, "depthshift", depthshift);
            ds_map_add(_lootDataMap, "i_index", i_index);
            ds_map_add(_lootDataMap, "image_xscale", image_xscale);
            ds_map_add(_lootDataMap, "image_yscale", image_yscale);
            ds_map_add(_lootDataMap, "image_angle", image_angle);
            ds_map_add(_lootDataMap, "charge", charge);
            ds_map_add(_lootDataMap, "stack", stack);
            ds_map_add_map(_lootDataMap, "dataMap", ds_map_clone(data));
        }
    }
    
    return _lootDataMap;
}
