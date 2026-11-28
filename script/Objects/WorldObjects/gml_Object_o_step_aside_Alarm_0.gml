if (instance_exists(owner) && instance_exists(target))
{
    turn_count = scr_tile_distance_min(owner, target);
    xx = scr_round_cell(owner.x);
    yy = scr_round_cell(owner.y);
    
    if (turn_count > 1 && ds_list_empty(owner.lock_turn))
    {
        with (owner)
        {
            scr_movementDust();
            
            if (!scr_one_path_move(other.target, true, id))
                instance_destroy(other.id);
        }
        
        alarm[0] = 2;
    }
    else
    {
        scr_skill_call_buff(6070, owner);
        
        if (turn_count == 1)
        {
            with (owner)
            {
                var _target = scr_get_target_array();
                
                for (var i = 0; i < array_length(_target); i++)
                {
                    other.target = _target[i];
                    scr_skill_hit(choose(960, 961));
                    
                    with (_target[i])
                        is_take_knockback = false;
                    
                    scr_skill_attack("2hStaff");
                    
                    if (_target[i].is_take_knockback)
                    {
                        if (is_player())
                        {
                            scr_skill_category_change_KD(5826, 2);
                            scr_skill_category_change_KD(6749, 2);
                        }
                        else
                        {
                            scr_skill_category_change_KD_enemy(id, -2, "staff");
                            scr_skill_category_change_KD_enemy(id, -2, undefined, -4, "spell");
                        }
                    }
                    
                    with (_target[i])
                        is_take_knockback = false;
                }
            }
        }
        
        if (is_player(owner))
        {
            with (o_player)
                event_user(5);
            
            with (o_fogrender)
                event_user(2);
        }
        
        event_inherited();
    }
}
else
{
    event_inherited();
}
