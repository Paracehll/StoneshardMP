event_inherited();
scr_skill_atr("consumed_by_fire");
scr_damage_init();

stats_calculate = function()
{
    if (save_counter)
    {
        ds_map_replace(data, "Healing_Received", 6 * save_counter);
        ds_map_replace(data, "FMB", -3 * save_counter);
        ds_map_replace(data, "Damage_Received", -3 * save_counter);
    }
};
