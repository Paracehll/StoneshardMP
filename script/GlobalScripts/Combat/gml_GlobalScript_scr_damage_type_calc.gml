function scr_damage_type_calc(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    var _dmgReal = 0;
    
    if (arg1 > 0)
    {
        var _partDamageNormalizer = arg1 / arg4;
        var _defRedux = max(arg5 * (arg6 * arg0.tmpDEF * _partDamageNormalizer), 0);
        var _resistanceRedux = max(1 - (arg2 / 100), 0);
        _dmgReal = math_round((arg1 - _defRedux) * _resistanceRedux * arg3);
    }
    
    return max(0, _dmgReal);
}

function scr_damage_block_calc(arg0, arg1, arg2, arg3)
{
    var _partDamageNormalizer = arg0 / arg2;
    var _BlockRedux = max(arg3 * arg1 * _partDamageNormalizer, 0);
    var _damage = arg0 - _BlockRedux;
    _tmpBlockReduction += min(arg0, _BlockRedux);
    return max(0, _damage);
}

function scr_damage_progress(arg0, arg1, arg2, arg3, arg4 = 100)
{
    var _progress_complete = false;
    arg1 += (arg4 * power(arg2 / (0.35 * max_hp), 1.285));
    
    if (arg1 >= 100)
    {
        arg1 = 0;
        _progress_complete = true;
        
        if (scr_actionsLogVisible())
            scr_actionsLog("effect" + string_replace(arg0, "_Progress", ""), [scr_actionsLogGetName(id)]);
    }
    
    variable_instance_set(id, arg0, arg1);
    return _progress_complete;
}

function scr_damage_progress_change(arg0 = -0.5, arg1 = "all")
{
    if (arg1 == "all")
    {
        Fire_Damage_Progress = clamp(Fire_Damage_Progress + arg0, 0, 100);
        Shock_Damage_Progress = clamp(Shock_Damage_Progress + arg0, 0, 100);
        Poison_Damage_Progress = clamp(Poison_Damage_Progress + arg0, 0, 100);
        Frost_Damage_Progress = clamp(Frost_Damage_Progress + arg0, 0, 100);
        Caustic_Damage_Progress = clamp(Caustic_Damage_Progress + arg0, 0, 100);
        Arcane_Damage_Progress = clamp(Arcane_Damage_Progress + arg0, 0, 100);
        Unholy_Damage_Progress = clamp(Unholy_Damage_Progress + arg0, 0, 100);
        Sacred_Damage_Progress = clamp(Sacred_Damage_Progress + arg0, 0, 100);
        Psionic_Damage_Progress = clamp(Psionic_Damage_Progress + arg0, 0, 100);
    }
    else
    {
        var _damage = variable_instance_get(id, arg1);
        variable_instance_set(id, arg1, clamp(_damage + arg0, 0, 100));
    }
}
