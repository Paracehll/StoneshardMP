function scr_globaltile_modifier_get(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY, arg3 = 0)
{
    if (0 || global.playerGridX == -4)
        return arg3;
    
    var _ownerLocation = scr_glmap_getOwnerLocation(arg1, arg2);
    var _modifiersMap = scr_globaltile_get("modifiersMap", _ownerLocation.x, _ownerLocation.y, -1, global.globaltile_lookup_temp);
    return (_modifiersMap == -1) ? arg3 : ds_map_find_value_ext(_modifiersMap, arg0, arg3);
}
