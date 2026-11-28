function scr_globaltile_reputation_get_perks(arg0, arg1)
{
    if (0 || global.playerGridX == -4)
        return [];
    
    var _ownerLocation = scr_glmap_getOwnerLocation(arg0, arg1);
    var _ownerX = _ownerLocation.x;
    var _ownerY = _ownerLocation.y;
    var _reputation = scr_globaltile_get("reputation", _ownerX, _ownerY, 0);
    var _locationKey = scr_globaltile_get("Location", _ownerX, _ownerY, "N/A");
    return scr_settlementReputationTierGetPerks(_locationKey, scr_settlementReputationTierGet(_reputation));
}
