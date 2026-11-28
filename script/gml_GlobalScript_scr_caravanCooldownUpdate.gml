function scr_caravanCooldownUpdate(arg0)
{
    ds_map_set(global.caravanDataMap, "movementCooldownTimestamp", scr_timeGetTimestamp());
    ds_map_set(global.caravanDataMap, "movementCooldown", scr_caravanSettingsGetCooldownTime(arg0));
}
