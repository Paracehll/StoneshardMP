function scr_skill_call_buff(arg0, arg1 = id, arg2 = 0, arg3 = 0, arg4 = -4)
{
    if (!instance_exists(arg1))
        return false;
    
    if (is_player(arg1))
        arg1 = 5376;
    
    with (arg0)
    {
        if (target == arg1)
        {
            value = arg2;
            attacker = arg4;
            
            if (arg3 != 0)
                damage = arg3;
            
            event_user(4);
        }
    }
}
