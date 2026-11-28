function scr_check_hand_slot(arg0, arg1)
{
    with (arg0)
    {
        if (children > 0)
        {
            with (children)
            {
                if (equipped && (slot == arg1 || arg1 == "all"))
                    return true;
            }
        }
    }
    
    return 0;
}
