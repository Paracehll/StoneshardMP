function scr_locationRoomEntityNpcSaveDataSet(arg0, arg1)
{
    with (arg0)
    {
        scr_enemy_collisions_clear(id);
        var _dataMap = ds_map_find_value_ext(arg1, "dataMap", -1);
        x = ds_map_find_value_ext(arg1, "x", x);
        y = ds_map_find_value_ext(arg1, "y", y);
        
        if (_dataMap != -1)
        {
            loadSelfData(_dataMap);
            event_user(11);
        }
        
        if (state == "transition")
            image_yscale = 0;
    }
}
