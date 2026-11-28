event_inherited();

with (target)
{
    ds_list_delete(lock_turn, 0);
    scr_enemy_toggle_flight(true);
}

net = scr_onUnitEffectDestroy(net);

with (target)
    scr_simple_particles_create(12878, 5, false);
