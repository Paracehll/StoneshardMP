if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point))
        {
            var _duration = (point.object_index == o_runic_boulder) ? point.duration : 3;
            
            with (point)
                scr_skill_call_passive(6543, other.owner);
            
            is_execute = true;
            
            for (var i = -2; i <= 2; i += 1)
            {
                for (var j = -2; j <= 2; j += 1)
                {
                    var _x = point.x + (26 * i);
                    var _y = point.y + (26 * j);
                    
                    if (!scr_pat_prototype(_x, _y, 0, 0) || scr_tile_get_instance(_x, _y, 0, 0))
                    {
                        with (instance_create_depth(_x, _y, 0, o_runic_explosion_impact))
                        {
                            owner = other.owner;
                            name = other.name;
                            
                            if (!(i == 0 && j == 0))
                            {
                                visible = false;
                                scr_light_off();
                            }
                            else
                            {
                                scr_set_lt();
                                always_visible = true;
                            }
                            
                            is_crit = other.is_crit;
                            duration = _duration;
                        }
                    }
                }
            }
            
            if (is_player(owner))
                scr_noise_produce(scr_noise_spell_cast(24), point.x div 26, point.y div 26);
            
            with (point)
            {
                if (object_index == o_runic_boulder)
                {
                    last_attacker = -4;
                    instance_destroy();
                }
            }
        }
    }
}
