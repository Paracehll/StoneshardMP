function scr_globaltile_reputation_get(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return -1;
    
    var _ownerLocation = scr_glmap_getOwnerLocation(arg0, arg1);
    var _ownerX = _ownerLocation.x;
    var _ownerY = _ownerLocation.y;
    return scr_globaltile_get("reputation", _ownerX, _ownerY, -1);
}
