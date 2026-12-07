function scr_characterStatsCraftFood()
{
    if (!(0 || global.playerGridX == -4))
    {
        var _id_name = idName;
        var _globalData = scr_atr("craftFoodMap");
        
        if (__is_undefined(_globalData))
        {
            _globalData = __dsDebuggerMapCreate();
            ds_map_add_map(global.characterDataMap, "craftFoodMap", _globalData);
        }
        
        var _count = ds_map_find_value(_globalData, _id_name);
        
        if (__is_undefined(_count))
            ds_map_add(_globalData, _id_name, 1);
        else
            ds_map_replace(_globalData, _id_name, _count + 1);
        
        var _size = ds_map_size(_globalData);
        var _key = ds_map_find_first(_globalData);
        var _max_value = 0;
        var _max_key = _id_name;
        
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
        
        scr_characterStatsUpdateReplace("favFoodCount", _max_value);
        scr_characterStatsUpdateReplace("favFood", _max_key);
    }
}
