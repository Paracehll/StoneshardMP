if (is_execute)
{
    var _candlesListSize = ds_list_size(candlesList);
    
    if (_candlesListSize > 0)
    {
        for (var _i = 0; _i < _candlesListSize; _i++)
            instance_destroy(ds_list_find_value(candlesList, _i));
        
        __dsDebuggerListClear(candlesList);
    }
}
else
{
    room_pack_store_instances(candlesList);
    scr_preset_create(x, y, "r_prce_crypt_grimoire", global.presets_map_encounter);
    var _candlesListSize = ds_list_size(candlesList);
    var _ownerID = id;
    
    for (var _i = 0; _i < _candlesListSize; _i++)
    {
        with (ds_list_find_value(candlesList, _i))
        {
            owner = _ownerID;
            
            with (light)
            {
                alpha /= 2;
                light_scale_x /= 4;
                light_scale_y = light_scale_x;
            }
        }
    }
}
