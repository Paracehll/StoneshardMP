function scr_magic_fumble(arg0, arg1, arg2, arg3, arg4 = id, arg5 = -4)
{
    var _damage = 0;
    var _caster_is_player = is_player(arg4);
    var _target_is_player = is_player(arg5);
    
    with (arg4)
    {
        if (_caster_is_player)
        {
            _damage = other.Backfire_Damage / (Magic_Power / 100);
            scr_psy_change("SanitySituational", -0.5 * (1 + ((4 * _damage) / max_hp)), "fumble");
        }
        else
        {
            _damage = (Backfire_Damage * arg0) / 100 / (Magic_Power / 100);
        }
    }
    
    if (_damage > 0)
    {
        var _damage_type = scr_skill_get_backfire_damage_type(arg1);
        
        with (instance_create_depth(x, y, depth, o_damage_dealer))
        {
            target = arg4;
            scr_damage_transfer(id, _damage_type, _damage);
            Armor_Piercing = 90;
            Spell_Armor_Piercing = Armor_Piercing;
            default_log = false;
            event_user(0);
            _damage = damage;
        }
    }
    
    if (_caster_is_player || scr_actionsLogVisible(arg4))
    {
        var _caster_name = scr_actionsLogGetName(arg4);
        var _target_name = scr_actionsLogGetName(arg5);
        var _spell_name_log = scr_actionsLogGetNameSkill(-4, arg3);
        var _caster_bodypart = scr_actionsLogGetTargetBodypart(arg4);
        
        if (arg2 == "Target Object" || arg2 == "Target Ally")
        {
            if (_damage > 0)
            {
                if (global.actionsLogBuffer == "")
                    global.actionsLogBuffer = scr_actionsLogGetSymbol("dot");
                
                if (_caster_bodypart != "N/A")
                    scr_actionsLog("castSpellTargetFumble", [_caster_name, _spell_name_log, _target_name, scr_colorTextStringColorTagApply(_damage, "~w~"), _caster_bodypart]);
                else
                    scr_actionsLog("castSpellTargetFumbleObject", [_caster_name, _spell_name_log, _target_name, scr_colorTextStringColorTagApply(_damage, "~w~")]);
            }
            else
            {
                scr_actionsLog("castSpellTargetFumbleNoDamage", [_caster_name, _spell_name_log, _target_name]);
            }
        }
        else if (_damage > 0)
        {
            if (global.actionsLogBuffer == "")
                global.actionsLogBuffer = scr_actionsLogGetSymbol("dot");
            
            if (_caster_bodypart != "N/A")
                scr_actionsLog("castSpellFumble", [_caster_name, _spell_name_log, scr_colorTextStringColorTagApply(_damage, "~w~"), _caster_bodypart]);
            else
                scr_actionsLog("castSpellFumbleObject", [_caster_name, _spell_name_log, scr_colorTextStringColorTagApply(_damage, "~w~")]);
        }
        else
        {
            scr_actionsLog("castSpellFumbleNoDamage", [_caster_name, _spell_name_log]);
        }
        
        with (arg4)
            scr_fumble_effect_create(x - random_range(-26, 26), y - 20);
    }
    
    scr_skill_call_buff(952, arg4);
}

function scr_skill_get_backfire_damage_type(arg0)
{
    var _damage_type = "Arcane_Damage";
    
    switch (arg0)
    {
        case "pyromancy":
            _damage_type = "Fire_Damage";
            break;
        
        case "geomancy":
        case "magic_mastery":
            _damage_type = "Arcane_Damage";
            break;
        
        case "electromancy":
            _damage_type = "Shock_Damage";
            break;
        
        case "necromancy":
        case "sanguimancy":
            _damage_type = "Unholy_Damage";
            break;
    }
    
    return _damage_type;
}
