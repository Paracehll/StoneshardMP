with (o_player)
{
    lock_movement = false;
    turn_available = true;
}

if (is_player(owner))
{
    if (turn_change)
    {
        with (owner)
            stats_is_change = true;
        
        scr_allturn();
        
        with (o_player)
            alarm[1] += 7;
    }
}
else
{
    with (owner)
    {
        lock_movement = false;
        is_use_skill = false;
        scr_atr_calc(id);
        
        with (dash_temp_target)
            instance_destroy();
        
        dash_temp_target = -4;
    }
}
