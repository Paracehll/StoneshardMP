event_inherited();

if (!is_load)
{
    scr_skill_call_buff(6065, owner);
    scr_skill_call_passive(6520, owner);
    
    with (owner)
    {
        with (scr_guiAnimation(914, 1, 1))
            scr_set_lt();
    }
}

with (target)
{
    __dsDebuggerMapClear(other.data);
    var _prr = PRR;
    var _crt_avoid = Crit_Avoid;
    _crt_avoid = math_round(AGL + PRC);
    
    if (is_player())
    {
        _prr = 10 + ((AGL + Vitality) * scr_shield_get_defence("PRR") * 0.01);
        var _shield_weight = scr_shield_get_weight();
        
        if (_shield_weight == "Light")
        {
            ds_map_add(other.data, "CTA", math_round(5 + (0.5 * AGL)));
            
            if (!other.is_load)
                scr_block_restore(math_round(2 * Vitality) / 100);
        }
        else
        {
            ds_map_add(other.data, "EVS", -200);
            
            if (_shield_weight == "Heavy")
                ds_map_add(other.data, "MP_Restoration", 33);
        }
    }
    
    ds_map_add(other.data, "PRR", _prr);
    ds_map_add(other.data, "Crit_Avoid", _crt_avoid);
    ds_map_add(other.data, "Block_Power", (Block_PowerMax * math_round(-5 + STR + Vitality)) / 100);
}
