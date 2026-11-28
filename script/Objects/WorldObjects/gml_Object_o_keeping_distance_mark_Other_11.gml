if (instance_exists(owner))
{
    x = owner.x;
    y = owner.y;
    
    if (is_player(owner))
    {
        owner = o_player.id;
        var _target_array = scr_enemy_count_player(1, true, false, false, false);
        var _array_length = array_length(_target_array);
        
        if (_array_length > 0)
            target = _target_array[irandom(_array_length - 1)];
    }
    else
    {
        target = owner.target;
    }
    
    if (instance_exists(target) && target != owner)
    {
        var _target = target;
        
        if (instance_is(_target, 3804) && !_target.has_the_high_ground)
        {
            with (owner)
            {
                scr_skill_attack("sword");
                scr_hit_deformation(other.target);
                
                if (scr_two_hands_check())
                {
                    var _slot = 4778;
                    
                    if (scr_is_weapon_type("sword"))
                        _slot = 4780;
                    
                    with (instance_create_depth(x, y, 0, o_offhand_atack_skill))
                    {
                        target = _target;
                        slot = _slot;
                    }
                }
                
                scr_atr_calc_combat();
            }
        }
    }
    
    instance_destroy();
}
