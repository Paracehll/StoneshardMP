function scr_globaltile_reputation_get_modifiers(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return [];
    
    var _perksArray = scr_globaltile_reputation_get_perks(arg0, arg1);
    var _perksArrayLength = array_length(_perksArray);
    var _array = [];
    
    for (var _i = 0; _i < _perksArrayLength; _i++)
        _array = array_key_value_combine(_array, scr_settlementReputationPerkGetModifiers(_perksArray[_i]));
    
    return _array;
}
