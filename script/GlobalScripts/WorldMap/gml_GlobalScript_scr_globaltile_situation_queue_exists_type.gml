function scr_globaltile_situation_queue_exists_type(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _ownerLocation = scr_glmap_getOwnerLocation(arg1, arg2);
    var _ownerX = _ownerLocation.x;
    var _ownerY = _ownerLocation.y;
    var _queueSituationsKeysArray = scr_globaltile_situations_queue_get(_ownerX, _ownerY);
    var _queueSituationsKeysArrayLength = array_length(_queueSituationsKeysArray);
    var _exists = false;
    
    for (var _i = 0; _i < _queueSituationsKeysArrayLength; _i++)
    {
        if (scr_settlementSituationGetType(_queueSituationsKeysArray[_i]) == arg0)
        {
            _exists = true;
            break;
        }
    }
    
    return _exists;
}
