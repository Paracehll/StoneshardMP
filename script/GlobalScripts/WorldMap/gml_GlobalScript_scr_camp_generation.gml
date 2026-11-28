function scr_camp_generation()
{
    if (scr_globaltile_get("Subtype") == "Camp")
    {
        var _camp = scr_globaltile_get("Preset", global.playerGridX, global.playerGridY, "N/A");
        var _hasWater = scr_glmap_hasWater(global.playerGridX, global.playerGridY);
        var _x = 0;
        var _y = 0;
        
        if (_hasWater)
        {
            _x = 0;
            _y = 0;
        }
        else
        {
            var _presetSizeArray = scr_preset_get_size(_camp, global.presets_map_encounter);
            _x = scr_round_cell((room_width - _presetSizeArray[0]) / 2);
            _y = scr_round_cell((room_height - _presetSizeArray[1]) / 2);
        }
        
        var _instancesList = __dsDebuggerListCreate();
        scr_locationRoomPresetBiomeCreate(_x, _y, _camp, _instancesList);
        var _instancesListSize = ds_list_size(_instancesList);
        var _i = 0;
        
        repeat (_instancesListSize)
        {
            var _isDestroyed = false;
            
            with (ds_list_find_value(_instancesList, _i))
            {
                if (object_index == o_hut_wall)
                {
                    event_perform(ev_alarm, 0);
                    _isDestroyed = true;
                }
            }
            
            if (_isDestroyed)
                ds_list_delete(_instancesList, _i);
            else
                _i++;
        }
        
        if (_hasWater)
        {
            __dsDebuggerListClear(global.campPresset);
            ds_list_copy(global.campPresset, _instancesList);
        }
        
        _instancesList = __dsDebuggerListDestroy(_instancesList);
    }
}
