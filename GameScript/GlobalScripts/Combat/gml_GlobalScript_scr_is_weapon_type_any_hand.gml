function scr_is_weapon_type_any_hand(arg0)
{
    with (o_inv_right_hand)
    {
        if (children > 0)
        {
            with (children)
            {
                if (equipped && (type == arg0 || arg0 == "all"))
                    return true;
            }
        }
    }
    
    with (o_inv_left_hand)
    {
        if (children > 0)
        {
            with (children)
            {
                if (equipped && (type == arg0 || arg0 == "all"))
                    return true;
            }
        }
    }
    
    return 0;
}
