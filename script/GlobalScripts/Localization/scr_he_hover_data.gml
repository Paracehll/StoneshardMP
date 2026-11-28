function scr_he_hover_data()
{
    if (gml_Script_scr_he_mode() == 2)
        return data;
    
    var _k = gml_Script_scr_he_key(id, false);
    
    if (_k == "" || !variable_instance_exists(id, "target") || !instance_exists(target))
        return data;
    
    if (!variable_global_exists("he_hover_map"))
        global.he_hover_map = ds_map_create();
    
    var _sum = global.he_hover_map;
    ds_map_clear(_sum);
    var _filter = is_player(target);
    var _foreign = gml_Script_scr_he_foreign(id);
    var _list = target.buffs;
    var _size = ds_list_size(_list);
    
    for (var _i = 0; _i < _size; _i++)
    {
        var _o = ds_list_find_value(_list, _i);
        
        if (gml_Script_scr_he_key(_o, false) == _k && (!_filter || gml_Script_scr_he_foreign(_o) == _foreign))
        {
            var _d = _o.data;
            var _key = ds_map_find_first(_d);
            
            while (!is_undefined(_key))
            {
                var _v = ds_map_find_value(_d, _key);
                
                if (ds_map_exists(_sum, _key))
                {
                    var _old = ds_map_find_value(_sum, _key);
                    
                    if (is_numeric(_old) && is_numeric(_v))
                        ds_map_set(_sum, _key, _old + _v);
                }
                else
                {
                    ds_map_set(_sum, _key, _v);
                }
                
                _key = ds_map_find_next(_d, _key);
            }
        }
    }
    
    return _sum;
}
