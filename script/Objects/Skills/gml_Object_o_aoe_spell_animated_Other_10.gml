if (instance_number(object_index) == 1 && is_player(owner) && scr_two_hands_check())
{
    if (instance_exists(o_pass_skill_dual_wielding_training) && o_pass_skill_dual_wielding_training.is_open)
    {
        var _length;
        
        if (!offhand_target || !instance_exists(offhand_target) || !object_is_ancestor(offhand_target.object_index, o_enemy))
        {
            offhand_target = -4;
            _length = array_length(target_execute_array);
            
            for (var i = 0; i < _length; i++)
            {
                var _target = target_execute_array[i];
                
                if (instance_exists(_target) && object_is_ancestor(_target.object_index, o_enemy))
                {
                    offhand_target = _target;
                    break;
                }
            }
        }
        
        if (offhand_target)
        {
            var _slot = 4780;
            
            if (scr_is_right_hand_type("sword"))
            {
                if (!scr_is_weapon_type("sword"))
                    _slot = 4778;
            }
            
            with (instance_create_depth(x, y, 0, o_offhand_atack_skill))
            {
                target = other.offhand_target;
                alarm[0] = 1;
                owner = other.id;
                slot = _slot;
                destroy_after_hit = true;
                
                if (_length > 1)
                    crowdcontrol_set_turn = false;
            }
        }
    }
    
    if (!offhand_target)
    {
        var _id = id;
        var _length = array_length(target_execute_array);
        
        if (_length == 1)
        {
            with (o_db_crowdcontrol)
            {
                if (target == _id.target_execute_array[0])
                {
                    is_attack = true;
                    break;
                }
            }
        }
        
        with (o_db_crowdcontrol)
        {
            if (_length == 0 || _length > 1 || target != _id.target_execute_array[0])
                event_user(4);
        }
    }
}
