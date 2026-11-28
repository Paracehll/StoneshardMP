function scr_locationRoomEntityLootInstanceGetHash(arg0)
{
    var _hash = "N/A";
    
    with (arg0)
    {
        if (object_index == o_weapon_loot)
            _hash = ds_map_find_value_ext(data, "idName", "N/A") + "_" + string(floor(x)) + "_" + string(floor(y));
        else
            _hash = object_get_name(object_index) + "_" + string(floor(x)) + "_" + string(floor(y));
    }
    
    return md5_string_utf8_test(_hash);
}
