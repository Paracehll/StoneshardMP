event_inherited();

with (target)
{
    ds_list_delete(lock_turn, 0);
    scr_enemy_toggle_flight(true);
}

net = scr_onUnitEffectDestroy(net);

if (netDropOnDestroy)
{
    if (save_counter > 0)
    {
        var _dur = save_counter;
        
        with (target)
        {
            with (scr_loot(4477, x, y, 100))
            {
                event_user(2);
                ds_map_set(data, "Duration", _dur);
            }
        }
    }
    else
    {
        with (target)
            scr_simple_particles_create(23, 5, false);
    }
}
