function scr_tl_occ(arg0)
{
    var _k = string(arg0);
    
    if (_k == "")
        return "";
    
    if (variable_global_exists("npc_info") && is_numeric(global.npc_info) && global.npc_info >= 0 && ds_exists(global.npc_info, ds_type_map))
    {
        var _v = ds_map_find_value(global.npc_info, _k);
        
        if (is_string(_v) && _v != "" && _v != "N/A")
            return _v;
    }
    
    return string_upper(string_char_at(_k, 1)) + string_delete(_k, 1, 1);
}
