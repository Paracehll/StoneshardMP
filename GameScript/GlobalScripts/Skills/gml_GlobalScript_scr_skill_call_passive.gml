function scr_skill_call_passive(arg0, arg1 = id, arg2 = -4, arg3 = false, arg4 = "", arg5 = 0)
{
    if (!instance_exists(arg1))
        return -4;
    
    arg1 = arg1.id;
    
    with (arg0)
    {
        if (owner == arg1 && is_open)
        {
            if (arg2)
                target = arg2;
            
            crit_attack = arg3;
            attack_result = arg4;
            damage = arg5;
            event_user(3);
            return id;
        }
    }
    
    return -4;
}
