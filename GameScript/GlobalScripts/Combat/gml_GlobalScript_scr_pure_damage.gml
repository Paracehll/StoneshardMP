function scr_pure_damage(arg0, arg1, arg2, arg3 = true, arg4 = "N/A", arg5 = "N/A", arg6 = 200)
{
    if (arg0 != -4 && !instance_exists(arg0))
        return 0;
    
    if (!instance_exists(arg1))
        return 0;
    
    if (scr_instance_exists_in_list(361, arg1.buffs))
        return 0;
    
    arg2 = math_round(arg2);
    scr_simple_damage(arg1, arg2, arg6);
    
    if (arg3 && scr_actionsLogVisible(arg1))
    {
        scr_damage_info(arg1, arg2, 0);
        scr_actionsLogHealthLoss(arg0, arg1, arg2, true, arg4, arg5);
    }
    
    return arg2;
}
