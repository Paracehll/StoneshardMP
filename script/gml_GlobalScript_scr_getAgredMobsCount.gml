function scr_getAgredMobsCount(arg0 = false, arg1 = false, arg2 = true, arg3 = false)
{
    var _cnt = 0;
    
    with (o_ancientTroll)
    {
        if (ai_is_on)
            return true;
    }
    
    with (o_vampire_archont)
    {
        if (is_battle)
            return true;
    }
    
    with (o_enemy)
    {
        if (visible || !arg2)
        {
            if (scr_isMobAgred(id) || (arg1 && state == "flee"))
            {
                if (!arg3 || !place_meeting(x, y, o_contract_prison_marker))
                {
                    _cnt++;
                    
                    if (arg0)
                        return _cnt;
                }
            }
        }
    }
    
    return _cnt;
}
