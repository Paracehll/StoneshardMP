function scr_caravanCooldownGetTurns(arg0 = "movementCooldownTimestamp", arg1 = "movementCooldown")
{
    if (0 || global.playerGridX == -4)
        return 0;
    
    var _cooldownTimestamp = ds_map_find_value_ext(global.caravanDataMap, arg0, 0);
    var _cooldown = ds_map_find_value_ext(global.caravanDataMap, arg1, 0);
    var _minutes = (_cooldown * 60) - scr_timeGetPassed(_cooldownTimestamp);
    return (_minutes > 0) ? ((_minutes * 60) / 30) : 0;
}
