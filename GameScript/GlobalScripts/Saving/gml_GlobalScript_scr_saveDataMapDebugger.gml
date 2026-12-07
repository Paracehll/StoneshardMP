function scr_saveDataMapDebugger(arg0)
{
    var _mapStringLength = string_length(arg0);
    var _keysArray = ["r_dungeon_4_6_1", "r_villagehallbarn_8_8", "r_global_8_8", "r_global_8_6", "r_global_6_8", "r_global_7_8", "r_villagehall02floor_8_8", "r_dungeon_4_9_1", "r_dungeon_10_5_1", "r_global_5_8", "r_global_5_6", "r_Herbalist01inside_8_8", "r_barn05_8_8", "r_villagehall01inside_8_8", "r_global_4_6", "r_global_4_8", "r_global_8_7", "r_dungeon_4_9_2", "r_global_8_9", "r_global_6_7", "r_global_7_5", "r_global_9_5", "r_global_8_5", "r_global_7_7", "r_global_10_5", "r_global_5_7", "r_taverninside2floor_8_8", "r_taverninside1floor_8_8", "r_taverninside3floor_8_8", "r_global_4_9", "r_global_4_7", "r_Tailor01inside_8_8"];
    var _keysArrayLength = array_length(_keysArray);
    
    for (var _i = 0; _i < _keysArrayLength; _i++)
    {
        var _key = "\"" + _keysArray[_i] + "\"";
        var _keyLength = string_length(_key);
        var _keyStartPosition = string_pos(_key, arg0);
        var _keyEndPosition = _mapStringLength;
        
        for (var _j = 0; _j < _keysArrayLength; _j++)
        {
            var _nextKey = "\"" + _keysArray[_j] + "\"";
            
            if (_key == _nextKey)
                continue;
            
            var _nextKeyStartPosition = string_pos(_nextKey, arg0);
            
            if (_nextKeyStartPosition > _keyStartPosition && _nextKeyStartPosition < _keyEndPosition)
                _keyEndPosition = _nextKeyStartPosition;
        }
        
        _keyStartPosition += (_keyLength + 2);
        
        if (_keyEndPosition == _mapStringLength)
            _keyEndPosition -= 1;
        else
            _keyEndPosition -= 2;
        
        var _subMapString = string_copy(arg0, _keyStartPosition, _keyEndPosition - _keyStartPosition);
        var _subMap = __dsDebuggerJsonDecode(_subMapString);
        
        if (_subMap == -1)
        {
            __show_debug_message("[!] MAP DECODING ERROR - " + _key);
            scr_fileSave(working_directory, _key + "_decodeError.map", _subMapString);
        }
        else
        {
            _subMap = __dsDebuggerMapDestroy(_subMap);
        }
    }
}
