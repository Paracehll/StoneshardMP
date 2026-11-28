function scr_psy_state_create(arg0, arg1, arg2)
{
    if (arg1 == -1 && instance_exists(arg2))
        return 0;
    
    with (c_state)
        instance_destroy();
    
    if (arg1 != -1)
    {
        if (scr_psy_get("Morale") > 50 && scr_psy_get("Sanity") > 50)
            arg1 *= scr_states_calc_psy_effect_duration();
    }
    
    var _effect = scr_effect_create(arg2, arg1);
    
    if (arg1 != -1)
        ds_map_set(psyData, arg0, arg1);
    
    ds_map_set(psyData, "ModCurrent", arg0);
    return _effect;
}
