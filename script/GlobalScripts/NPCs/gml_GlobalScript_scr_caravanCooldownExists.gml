function scr_caravanCooldownExists(arg0 = true)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _cooldownTimestamp = ds_map_find_value_ext(global.caravanDataMap, "movementCooldownTimestamp", 0);
    var _cooldown = ds_map_find_value_ext(global.caravanDataMap, "movementCooldown", 0);
    var _horseCooldownTimestamp = ds_map_find_value_ext(global.caravanDataMap, "horseCooldownTimestamp", 0);
    var _horseCooldown = ds_map_find_value_ext(global.caravanDataMap, "horseCooldown", 0);
    
    if (arg0)
        return scr_timeGetPassed(_cooldownTimestamp, 2) < _cooldown || scr_timeGetPassed(_horseCooldownTimestamp, 2) < _horseCooldown;
    else
        return scr_timeGetPassed(_cooldownTimestamp, 2) < _cooldown;
}
