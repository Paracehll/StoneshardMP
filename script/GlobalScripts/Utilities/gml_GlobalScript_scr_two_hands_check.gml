function scr_two_hands_check(arg0 = false)
{
    if (scr_is_weapon_type_shooting())
        return false;
    
    if (instance_exists(o_player))
    {
        if (o_player.isGround == -1)
            return false;
    }
    
    if (instance_exists(o_inv_right_hand) && instance_exists(o_inv_left_hand))
    {
        if (o_inv_right_hand.children && o_inv_left_hand.children)
        {
            if (instance_exists(o_inv_right_hand.children) && instance_exists(o_inv_left_hand.children))
            {
                if (!__is_undefined(ds_map_find_value(o_inv_left_hand.children.data, "DMG")) && !__is_undefined(ds_map_find_value(o_inv_right_hand.children.data, "DMG")))
                {
                    var _type_left = o_inv_left_hand.children.type;
                    var _type_right = o_inv_right_hand.children.type;
                    
                    if (_type_left != "shield" && _type_right != "shield")
                    {
                        if (!arg0 || _type_left == _type_right)
                            return true;
                    }
                }
            }
        }
    }
    
    return false;
}
