if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point))
        {
            var dur = 8;
            
            if (is_crit)
                dur *= max(1, owner.Miracle_Power / 100);
            
            with (point)
                scr_skill_call_passive(6543, other.owner);
            
            is_execute = true;
            
            for (var i = -1; i <= 1; i += 1)
            {
                for (var j = -1; j <= 1; j += 1)
                {
                    if (i == 0 && j == 0)
                        continue;
                    
                    var _x = point.x + (26 * i);
                    var _y = point.y + (26 * j);
                    
                    if (!scr_pat_prototype(_x, _y, 0, 0) || scr_tile_get_instance(_x, _y, 0, 0))
                    {
                        with (instance_create_depth(_x, _y + 7, 0, o_stone_spikes_impact))
                        {
                            owner = other.owner;
                            name = other.name;
                            damage = 0;
                            duration = dur;
                            is_crit = other.is_crit;
                            alarm[1] = random_range(1, 15);
                        }
                    }
                    
                    with (instance_create_depth(_x, _y, 0, o_stone_spikes_spawner))
                    {
                        owner = other.owner;
                        duration = dur;
                        boulder = other.point;
                    }
                }
            }
            
            if (is_player(owner))
                scr_noise_produce(scr_noise_spell_cast(16), point.x div 26, point.y div 26);
        }
    }
}
