function scr_crossbow_is_armed(arg0 = 4777)
{
    with (arg0)
    {
        with (children)
        {
            if (equipped && haveAmmunitionSlot && isCrossbow)
            {
                var _bolt = scr_inv_atr("bolt");
                
                if (_bolt == "" || __is_undefined(_bolt))
                    return 0;
                else
                    return 1;
            }
        }
    }
    
    return -4;
}
