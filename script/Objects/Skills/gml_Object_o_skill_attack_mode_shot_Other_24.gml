if (guiInteractiveState == 20)
{
    if (is_activate)
    {
        if (instance_exists(o_player) && !o_floor_target.alarm[2])
        {
            if (ds_list_empty(o_player.lock_attack))
            {
                if (!scr_unitTurnGetTime() && is_allow_actions())
                    event_inherited();
            }
        }
        
        with (o_floor_target)
            can_move = false;
    }
}
else
{
    event_inherited();
}
