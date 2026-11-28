function scr_globaltile_reputation_perk_exists(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _ownerLocation = scr_glmap_getOwnerLocation(arg1, arg2);
    var _ownerX = _ownerLocation.x;
    var _ownerY = _ownerLocation.y;
    var _reputation = scr_globaltile_get("reputation", _ownerX, _ownerY);
    var _locationKey = scr_globaltile_get("Location", _ownerX, _ownerY);
    return scr_settlementReputationPerkExists(_locationKey, _reputation, arg0);
}
