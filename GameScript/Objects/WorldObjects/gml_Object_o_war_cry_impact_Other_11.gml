if (!is_created && instance_exists(owner))
{
    is_created = true;
    target = scr_tile_get_instance(x, y, 0, 0);
    
    if (target && instance_exists(target))
    {
        if (!object_is_ancestor(target.object_index, o_unit) || (is_player(owner) && !target.is_player_enemy))
        {
            instance_destroy();
            exit;
        }
        
        event_inherited();
        
        with (target)
        {
            with (scr_guiAnimation_ext(x, y, 1772))
                block_disable_frame = 0;
        }
        
        if (scr_chance_value((45 + (3 * owner.WIL) + (100 - target.morale_value)) - target.Stun_Resistance))
        {
            var _buff = -4;
            
            if (scr_chance_value(50))
                _buff = scr_effect_create(5930, 6, target, target);
            else
                _buff = scr_effect_create(5920, choose(2, 3), target, target);
            
            if (_buff)
            {
                with (owner)
                {
                    var _rage = scr_instance_exists_in_list(6107);
                    
                    with (_rage)
                    {
                        if (duration <= 18)
                            duration += 2;
                    }
                }
            }
        }
    }
}

instance_destroy();
