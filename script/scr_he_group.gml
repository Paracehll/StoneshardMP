function scr_he_group(arg0, arg1, arg2)
{
    var _k = gml_Script_scr_he_key(arg0, arg2);
    
    if (_k == "")
        return 0;
    
    var _atr = arg0.atr;
    var _first = -4;
    var _n = 0;
    var _size = ds_list_size(arg1);
    
    for (var _i = 0; _i < _size; _i++)
    {
        var _o = ds_list_find_value(arg1, _i);
        
        if (gml_Script_scr_he_key(_o, arg2) == _k)
        {
            if (_first == -4)
                _first = _o;
            
            if (_o.atr == _atr)
                _n++;
        }
    }
    
    if (_first != arg0)
        return 0;
    
    return max(1, _n);
}
