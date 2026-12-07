function scr_states_calc_psy_effect_multiplier(arg0 = -4)
{
    var _effect_ref = scr_ref(1);
    scr_perkTriggerCall(UnknownEnum.Value_15, arg0, _effect_ref);
    var _effect = _effect_ref.unwrap();
    
    with (o_inv_benor_crown)
        _effect += 0.25;
    
    return _effect;
}

function scr_states_calc_psy_effect_duration(arg0 = -4)
{
    var _duration_effect_ref = scr_ref(1);
    scr_perkTriggerCall(UnknownEnum.Value_16, arg0, _duration_effect_ref);
    var _duration_effect = _duration_effect_ref.unwrap();
    
    with (o_inv_benor_crown)
        _duration_effect += 0.25;
    
    return _duration_effect;
}

enum UnknownEnum
{
    Value_15 = 15,
    Value_16
}
