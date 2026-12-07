if (instance_is(targ, 3804))
{
    if (targ.isFakeMob)
        exit;
}

if (instance_exists(o_controller))
{
    if (!is_disarm)
    {
        if (targ > 0)
        {
            if (instance_exists(targ))
            {
                if (object_is_ancestor(targ.object_index, o_enemy) || object_is_ancestor(targ.object_index, o_player))
                {
                    visible = true;
                    image_alpha = 1;
                    
                    if (is_spawner == true)
                    {
                        target = targ;
                        event_user(8);
                    }
                    else
                    {
                        with (targ)
                            other.avoid_chance = min(Avoiding_Trap * other.can_avoid, 100);
                        
                        if (!scr_chance_value(avoid_chance))
                        {
                            image_speed = 1;
                            target = targ;
                            event_user(8);
                            target = -4;
                            targ = -4;
                        }
                        else
                        {
                            target = targ;
                            scr_damage_info(target, ds_list_find_value(global.other_hover, 28), 0);
                            
                            if (is_player(target))
                                scr_random_speech("trapAvoid", -4, target);
                            
                            locate = 1;
                            
                            if (is_player(targ.object_index))
                            {
                                with (o_floor_target)
                                    can_move = true;
                            }
                            
                            targ = -4;
                        }
                    }
                }
            }
        }
    }
}
