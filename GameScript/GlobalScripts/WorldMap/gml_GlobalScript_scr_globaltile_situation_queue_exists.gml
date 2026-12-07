function scr_globaltile_situation_queue_exists(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _ownerLocation = scr_glmap_getOwnerLocation(arg1, arg2);
    var _ownerX = _ownerLocation.x;
    var _ownerY = _ownerLocation.y;
    var _queueSituationsKeysArray = scr_globaltile_situations_queue_get(_ownerX, _ownerY);
    return scr_array_get_index(_queueSituationsKeysArray, arg0) != -1;
}
