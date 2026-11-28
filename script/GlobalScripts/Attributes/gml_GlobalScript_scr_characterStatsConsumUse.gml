function scr_characterStatsConsumUse(arg0 = "")
{
    if (!(0 || global.playerGridX == -4))
    {
        scr_characterStatsUpdateAdd("usedConsumables", 1);
        
        if (arg0 == "")
            arg0 = ds_map_find_value(data, "idName");
        
        if (__is_undefined(arg0))
            return false;
        
        var _globalData = scr_atr("usedConsum");
        var _count = ds_map_find_value(_globalData, arg0);
        
        if (__is_undefined(_count))
            ds_map_add(_globalData, arg0, 1);
        else
            ds_map_replace(_globalData, arg0, _count + 1);
        
        var _size = ds_map_size(_globalData);
        var _key = ds_map_find_first(_globalData);
        var _max_value = 0;
        var _max_key = arg0;
        
        for (var i = 0; i < _size; i++)
        {
            var _value = ds_map_find_value(_globalData, _key);
            
            if (_value > _max_value)
            {
                _max_value = _value;
                _max_key = _key;
            }
            
            _key = ds_map_find_next(_globalData, _key);
        }
        
        scr_characterStatsUpdateReplace("consumableFav", _max_key);
    }
}
