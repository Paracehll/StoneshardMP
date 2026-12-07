event_inherited();

with (owner)
{
    scr_restore_mp(id, 9, scr_actionsLogGetName(other.id));
    scr_map_kd_decrease();
}

save_counter = min(save_counter + 1, 10);
stats_calculate();
