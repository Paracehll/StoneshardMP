if (is_open)
{
    __dsDebuggerMapClear(data);
    
    if (scr_two_hands_check())
    {
        var _right_slot = o_inv_right_hand.children;
        var _left_slot = o_inv_left_hand.children;
        
        if (instance_exists(_right_slot) && instance_exists(_left_slot))
        {
            if (_right_slot.type != _left_slot.type)
            {
                ds_map_add(data, "Cooldown_Reduction", -math_round(1 + (0.5 * global.open_weapon_one_hand_skills)));
            }
            else
            {
                ds_map_add(data, "Mainhand_Efficiency", math_round(1 + (0.5 * global.open_weapon_one_hand_skills)));
                ds_map_add(data, "FMB", -3);
            }
        }
    }
}

__dsDebuggerMapClear(text_map);
ds_map_add(text_map, "Hand_Efficiency", math_round(1 + (0.5 * global.open_weapon_one_hand_skills)));
ds_map_add(text_map, "Cooldown_Duration", -math_round(1 + (0.5 * global.open_weapon_one_hand_skills)));
boost_hands = false;
event_inherited();
