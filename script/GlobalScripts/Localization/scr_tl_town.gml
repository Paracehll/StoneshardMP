function scr_tl_town(arg0)
{
    var _k = string(arg0);
    
    if (_k != "" && variable_global_exists("location_titles") && is_numeric(global.location_titles) && global.location_titles >= 0 && ds_exists(global.location_titles, ds_type_map))
    {
        var _v = ds_map_find_value(global.location_titles, _k);
        
        if (is_string(_v) && _v != "")
            return _v;
    }
    
    return _k;
}
