function scr_damage_with_calc(arg0 = target, arg1 = true, arg2 = 0, arg3 = id, arg4 = false, arg5 = "NA")
{
    if (is_player(arg0))
        arg0 = o_player.id;
    
    if (!instance_exists(arg0))
        return 0;
    
    if (!scr_can_be_broken(arg0))
        return 0;
    
    if (arg2 > 0)
    {
        Armor_Piercing = arg2;
        Spell_Armor_Piercing = arg2;
    }
    
    with (arg0)
    {
        if (arg5 != "NA")
            arg5 = scr_choose_body_part(arg5);
    }
    
    var dmg = scr_damage_calculation(arg0, 1, 0, arg5, false, arg3, true, arg4);
    
    if (dmg > 0)
    {
        if (arg1 && scr_actionsLogVisible(arg0))
            scr_actionsLogHealthLoss(arg3, arg0, dmg);
        
        scr_simple_damage(arg0, dmg);
        scr_damage_info(arg0, dmg, 0);
    }
    
    with (arg0)
        scr_skill_call_buff(1568);
    
    return dmg;
}
