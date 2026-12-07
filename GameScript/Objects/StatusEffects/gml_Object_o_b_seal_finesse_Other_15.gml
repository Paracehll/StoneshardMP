if (stage < 1)
{
    instance_destroy();
}
else
{
    event_inherited();
    ds_map_replace(data, "Miscast_Chance", -3 * stage);
    ds_map_replace(data, "FMB", -3 * stage);
    ds_map_replace(data, "Cooldown_Reduction", -3 * stage);
    ds_map_replace(data, "Backfire_Damage_Change", -3 * stage);
}
