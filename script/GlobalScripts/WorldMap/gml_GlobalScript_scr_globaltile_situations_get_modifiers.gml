function scr_globaltile_situations_get_modifiers(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return [];
    
    var _situationsArray = scr_globaltile_situations_get(arg0, arg1);
    var _situationsArrayLength = array_length(_situationsArray);
    var _array = [];
    
    for (var _i = 0; _i < _situationsArrayLength; _i++)
        _array = array_key_value_combine(_array, scr_settlementSituationGetModifiers(_situationsArray[_i]));
    
    return _array;
}
