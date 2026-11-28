scr_playerTileborderTransition();
end_turn = true;

if (!global.skill_activate)
{
    if (context_target_id != -4)
    {
        with (context_target_id)
        {
            var inter;
            
            if (object_is_ancestor(object_index, o_particles) || object_is_ancestor(object_index, o_trap))
                inter = scr_tile_distance_min(id, 5376) <= 1;
            else
                inter = scr_can_interract_posgrid(id, in_grid);
            
            if (inter)
            {
                scr_stop_player();
                
                if (interract_event != -4)
                    event_user(interract_event);
                
                other.context_target_id = -4;
            }
        }
    }
    else if (!instance_exists(o_dialogue))
    {
        with (o_floor_target)
            event_user(1);
    }
}
else
{
    context_target_id = -4;
}

with (o_floor_target)
    path = -4;

if (!force_stop)
{
    if (instance_exists(o_enemy) && path != -1 && !scr_unitTurnGetTime() && !scr_getAgredMobsCount(true))
        event_perform(ev_alarm, 4);
    else
        scr_unitTurnNext();
}

force_stop = false;
