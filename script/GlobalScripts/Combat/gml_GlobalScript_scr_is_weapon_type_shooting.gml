function scr_is_weapon_type_shooting()
{
    with (o_inv_right_hand)
    {
        if (children > 0)
        {
            with (children)
            {
                if (equipped && haveAmmunitionSlot)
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
                if (equipped && haveAmmunitionSlot)
                    return true;
            }
        }
    }
    
    return 0;
}
