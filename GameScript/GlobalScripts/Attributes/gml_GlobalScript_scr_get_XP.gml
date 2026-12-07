function scr_get_XP(arg0)
{
    if (instance_exists(o_player))
    {
        var _xp = math_round((arg0 * o_player.Received_XP) / 100);
        
        if (instance_exists(o_state_irrationality))
            _xp = max(math_round(_xp * (1 + random_range(-0.5, 0.2))), 1);
        
        scr_atr_incr("XP", _xp);
        
        with (scr_instance_exists_in_list(1857, o_player.buffs))
        {
            duration -= math_round((0.25 * _xp) / (o_player.LVL / 6));
            
            if (duration <= 0)
                instance_destroy();
        }
        
        return _xp;
    }
    
    return -4;
}
