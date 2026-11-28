function scr_is_right_hand_type(arg0)
{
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
