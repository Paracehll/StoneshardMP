function scr_ressurection(arg0 = 100, arg1 = 0.66, arg2 = 0.5, arg3 = 0, arg4 = 0, arg5 = 0, arg6 = 1, arg7 = -4)
{
    var _mob_count = 0;
    
    with (o_corpse)
    {
        if (can_resurrect && !is_busy && scr_chance_value(arg0) && typeID == "undead" && !scr_pat_prototype(x, y, 0, 0))
        {
            if (!arg3 || scr_tile_distance(id, other.owner) <= arg3)
            {
                if ((!arg4 && !is_quest_corpse) || is_quest_corpse)
                {
                    if (arg7 == -4 || object_is(enemy_object_index, arg7))
                    {
                        is_busy = true;
                        
                        with (instance_create_depth(x, y, 0, o_ressurection))
                        {
                            target = other.id;
                            owner = other.id;
                            restore_percent = arg1;
                            KD_percent = arg2;
                            gain_xp_k = arg6;
                            _mob_count++;
                            
                            if (arg5 > 0 && _mob_count >= arg5)
                                return 0;
                        }
                    }
                }
            }
        }
    }
}
