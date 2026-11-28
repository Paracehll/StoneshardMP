if (scr_two_hands_check())
{
    var _right_slot = o_inv_right_hand.children;
    var _left_slot = o_inv_left_hand.children;
    
    if (instance_exists(_right_slot) && instance_exists(_left_slot))
    {
        if (_right_slot.type != _left_slot.type)
            scr_temp_incr_atr("Offhand_Efficiency", 20, 1, owner, owner, true, true);
    }
}
