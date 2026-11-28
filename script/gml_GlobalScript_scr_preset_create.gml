function scr_preset_create(arg0, arg1, arg2, arg3, arg4 = -1)
{
    var _presetMap = scr_preset_get_map(arg2, arg3);
    
    if (_presetMap == -1)
    {
        show_error_message("PRESET CREATION ERROR", "Preset with name \"" + arg2 + "\" not found!");
    }
    else
    {
        if (arg4 != -1)
            room_pack_store_instances(arg4);
        
        room_pack_load_map(_presetMap, arg0, arg1);
    }
}
