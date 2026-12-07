function scr_hearing_indicator_fake()
{
    if (instance_exists(o_player))
    {
        var _fakaDangerRadius = o_player.VSN * 2 * 26;
        var _chance = instance_exists(o_db_whispers) * 14;
        
        with (o_state_paranoia)
            _chance += 5;
        
        if (scr_chance_value(_chance))
        {
            repeat (100)
            {
                var _xx = o_player.x + irandom_range(-_fakaDangerRadius, _fakaDangerRadius);
                var _yy = o_player.y + irandom_range(-_fakaDangerRadius, _fakaDangerRadius);
                
                if (!scr_pat_prototype(_xx, _yy, 0, 0))
                {
                    instance_create_depth(scr_round_cell(_xx) + 13, scr_round_cell(_yy) + 13, depth, o_hearing_indicator_fake);
                    break;
                }
            }
        }
    }
}
