function scr_globaltile_situation_exists_type(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _ownerLocation = scr_glmap_getOwnerLocation(arg1, arg2);
    var _ownerX = _ownerLocation.x;
    var _ownerY = _ownerLocation.y;
    var _situationsKeysArray = scr_globaltile_situations_get(_ownerX, _ownerY);
    var _situationsKeysArrayLength = array_length(_situationsKeysArray);
    var _exists = false;
    
    for (var _i = 0; _i < _situationsKeysArrayLength; _i++)
    {
        if (scr_settlementSituationGetType(_situationsKeysArray[_i]) == arg0)
        {
            _exists = true;
            break;
        }
    }
    
    return _exists;
}
