function scr_tl_t(arg0)
{
    var _lang = scr_tl_lang();
    var _ok = variable_global_exists("tl_i18n_map") && is_numeric(global.tl_i18n_map) && global.tl_i18n_map >= 0 && ds_exists(global.tl_i18n_map, ds_type_map);
    
    if (!_ok || !variable_global_exists("tl_i18n_lang") || global.tl_i18n_lang != _lang)
    {
        if (_ok)
            ds_map_clear(global.tl_i18n_map);
        else
            global.tl_i18n_map = ds_map_create();
        
        global.tl_i18n_lang = _lang;
        var _rows = scr_tl_i18n_data();
        var _rowCount = is_array(_rows) ? array_length(_rows) : 0;
        
        for (var i = 0; i < _rowCount; i++)
        {
            var _rest = _rows[i];
            
            if (!is_string(_rest))
                continue;
            
            var _cells = array_create(13, "");
            
            for (var _n = 0; _n < 13; _n++)
            {
                var _p = string_pos(";", _rest);
                
                if (_p == 0)
                {
                    _cells[_n] = _rest;
                    break;
                }
                
                _cells[_n] = string_copy(_rest, 1, _p - 1);
                _rest = string_delete(_rest, 1, _p);
            }
            
            var _val = _cells[_lang];
            
            if (_val == "")
                _val = _cells[2];
            
            if (_cells[0] != "")
                ds_map_set(global.tl_i18n_map, _cells[0], _val);
        }
    }
    
    var _v = ds_map_find_value(global.tl_i18n_map, arg0);
    
    if (is_string(_v))
        return _v;
    
    return string(arg0);
}
