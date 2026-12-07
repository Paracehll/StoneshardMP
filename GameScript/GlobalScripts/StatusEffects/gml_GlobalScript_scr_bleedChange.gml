function scr_bleedChange(arg0, arg1, arg2, arg3 = arg0.Bleeding_Resistance, arg4 = id)
{
    if (!instance_exists(arg0))
        return false;
    
    if (arg3 >= 100 || arg0.Bleeding_Immunity)
        return false;
    
    if (arg1 == "")
        return false;
    
    var _obj = __asset_get_index("o_db_bleed_" + arg1);
    var _condition = min(100, ds_map_find_value(arg0.Body_Parts_map, arg1));
    arg2 *= (1 + power(1 - (_condition / 100), 1.65));
    var _bleed = scr_instance_exists_in_list(_obj, arg0.buffs);
    
    if (!_bleed)
    {
        if (scr_effect_create(_obj, arg2, arg0, arg0))
        {
            scr_skill_call_passive(6647);
            
            if (is_player(arg4))
                scr_characterStatsUpdateAdd("bleeding", 1);
            else if (is_player(arg0))
                scr_characterStatsUpdateAdd("bleedingReceived", 1);
        }
    }
    else
    {
        with (_bleed)
            scr_modifer_duration_change(arg2);
        
        if (is_player(arg0))
            scr_random_speech("bleedingStacks", -4, arg0, true);
    }
    
    return _bleed;
}
