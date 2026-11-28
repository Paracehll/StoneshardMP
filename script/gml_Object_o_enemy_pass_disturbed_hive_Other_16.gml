event_inherited();

if (instance_exists(owner))
{
    if (scr_instance_exists_in_list(5950, owner.buffs))
        exit;
    
    if (!kd && save_counter < 9)
    {
        var _owner = owner;
        var _hornets_count = 0;
        
        with (o_hornets)
        {
            if (owner == _owner)
                _hornets_count++;
        }
        
        if (_hornets_count < limit)
        {
            with (owner)
            {
                var _array = scr_tile_around_target(id, 2, 1, true);
                
                if (array_length(_array))
                {
                    other.kd = 8;
                    var _x = x + _array[0];
                    var _y = y + _array[1];
                    
                    with (scr_enemy_summon(_x, _y, 5145, 5782, _owner))
                        invisible = !is_visible(_owner);
                    
                    other.save_counter++;
                }
            }
        }
    }
    else
    {
        kd--;
    }
}
