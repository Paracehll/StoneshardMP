function scr_globaltile_modifiers_update(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _reputationModifiers = scr_globaltile_reputation_get_modifiers(arg0, arg1);
    var _situationsModifiers = scr_globaltile_situations_get_modifiers(arg0, arg1);
    var _modifiersArray = array_key_value_combine(_reputationModifiers, _situationsModifiers);
    var _modifiersArrayLength = array_length(_modifiersArray);
    scr_globaltile_delete_map("modifiersMap", arg0, arg1, 1);
    
    if (_modifiersArrayLength > 0)
    {
        var _modifiersMap = __dsDebuggerMapCreate();
        
        for (var _i = 0; _i < _modifiersArrayLength; _i += 2)
        {
            var _modifierKey = _modifiersArray[_i];
            var _modifierValue = _modifiersArray[_i + 1];
            ds_map_set(_modifiersMap, _modifierKey, _modifierValue);
        }
        
        scr_globaltile_set_map("modifiersMap", _modifiersMap, arg0, arg1, 1);
    }
}
