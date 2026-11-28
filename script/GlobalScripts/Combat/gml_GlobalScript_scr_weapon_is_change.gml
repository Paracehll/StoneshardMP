function scr_weapon_is_change()
{
    var _left_weapon = o_inv_left_hand.children;
    var _right_weapon = o_inv_right_hand.children;
    var _target = o_player.id;
    
    if (_left_weapon && _right_weapon && instance_exists(_left_weapon) && instance_exists(_right_weapon))
    {
        var _left_type = _left_weapon.type;
        var _right_type = _right_weapon.type;
        
        if (_right_weapon.hands == 1 && _left_type != "shield" && _right_type != "shield" && _left_type != "arrows" && _right_type != "arrows" && !__is_undefined(ds_map_find_value(_left_weapon.data, "DMG")) && !__is_undefined(ds_map_find_value(_right_weapon.data, "DMG")))
        {
            if (!instance_exists(o_db_dual_wielding))
                scr_effect_create(6169, 1, _target, _target);
        }
        else if (_left_type == "shield" && _right_type == "shield")
        {
            if (!instance_exists(o_db_dual_shield))
                scr_effect_create(6170, 1, _target, _target);
        }
    }
    
    with (o_db_dual_wielding)
        event_user(0);
    
    with (o_db_dual_shield)
        event_user(0);
    
    with (c_buff)
        event_user(6);
    
    with (o_skill_passive)
    {
        if (is_open && !is_enemy_skill)
        {
            if (weapon != "any")
            {
                if (instance_exists(o_player))
                {
                    var _can_work = true;
                    
                    if (weapon == "range" && !scr_is_weapon_type_shooting())
                        _can_work = false;
                    else if (weapon == "dual" && !scr_two_hands_check())
                        _can_work = false;
                    else if (!scr_is_weapon_type_any_hand(weapon))
                        _can_work = false;
                    
                    if (!_can_work)
                    {
                        with (o_temp_incr_atr)
                        {
                            if (source == other.object_index && is_player(target))
                                instance_destroy();
                        }
                    }
                }
            }
        }
    }
    
    with (o_intransigence_mark)
        event_user(3);
}
