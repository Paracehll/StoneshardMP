function scr_attack_result_crit_modifiers_apply(arg0, arg1, arg2, arg3, arg4)
{
    if (!instance_exists(arg0))
        return 0;
    
    if (!scr_can_be_broken(arg0))
        return 0;
    
    var _weapon = "shield";
    var _is_stuff = false;
    var _slayHead = false;
    
    if (!arg2)
    {
        _weapon = weapon;
    }
    else
    {
        var _slot = o_inv_right_hand.children;
        
        if (instance_exists(_slot) && _slot.equipped)
            _weapon = _slot.type;
        
        _slot = o_inv_left_hand.children;
        
        if (instance_exists(_slot) && _weapon == "shield")
        {
            if (_slot.equipped)
                _weapon = _slot.type;
        }
    }
    
    switch (_weapon)
    {
        case "mace":
            Daze_Chance += 25;
            break;
        
        case "axe":
            Bodypart_Damage += 30;
            break;
        
        case "sword":
            Bleeding_Chance += 25;
            break;
        
        case "dagger":
            CRTD += 50;
            
            if (arg2 && arg4)
            {
                with (arg0)
                    scr_restore_mp(id, -min(math_round(0.1 * max_mp), 25));
            }
            
            break;
        
        case "2hsword":
            Bleeding_Chance += 50;
            break;
        
        case "2hStaff":
            Manasteal += 50;
            break;
        
        case "spear":
            Immob_Chance += 50;
            
            if (!shoot_attack)
                scr_skill_call_passive(6625, id, arg0);
            
            break;
        
        case "2haxe":
            Bodypart_Damage += 60;
            break;
        
        case "2hmace":
            Daze_Chance += 50;
            break;
        
        case "crossbow":
            Immob_Chance += 100;
        
        case "bow":
            Knockback_Chance += 50;
            break;
        
        case "sling":
            Stagger_Chance += 50;
            break;
    }
    
    if (arg2)
    {
        scr_characterStatsUpdateAdd("crits", 1);
        
        if (scr_psy_get("CritTime") == 0)
        {
            scr_psy_change("MoraleSituational", 0.5, "attack_crit");
            scr_psy_set("CritTime", 10, "crit_time");
        }
    }
    else if (arg3)
    {
        scr_characterStatsUpdateAdd("critsReceived", 1);
    }
}
