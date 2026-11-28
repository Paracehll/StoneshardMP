function scr_preset_get_size(arg0, arg1)
{
    var _presetMap = scr_preset_get_map(arg0, arg1);
    
    if (_presetMap == -1)
        return [-1, -1];
    else
        return [ds_map_find_value(ds_map_find_value(_presetMap, "roomSettings"), "Width"), ds_map_find_value(ds_map_find_value(_presetMap, "roomSettings"), "Height")];
}
