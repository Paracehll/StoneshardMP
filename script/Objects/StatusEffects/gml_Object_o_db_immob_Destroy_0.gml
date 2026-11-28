event_inherited();

with (target)
{
    ds_list_delete(lock_turn, 0);
    scr_enemy_toggle_flight(true);
}
