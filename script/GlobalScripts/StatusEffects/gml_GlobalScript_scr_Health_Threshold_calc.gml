function scr_Health_Threshold_calc(arg0)
{
    var value = 0;
    var key = ds_map_find_first(Body_Parts_map);
    var _array_k = scr_Health_Threshold_adaptability(arg0);
    var _size = ds_map_size(Body_Parts_map);
    
    repeat (_size)
    {
        if (key == "head" || key == "tors")
            value += (_array_k[0] * (injury_point - ds_map_find_value(Body_Parts_map, key)));
        else
            value += (_array_k[1] * (injury_point - ds_map_find_value(Body_Parts_map, key)));
        
        key = ds_map_find_next(Body_Parts_map, key);
    }
    
    if (!arg0)
        return value;
    else
        return value - scr_inv_buff_param_ext("Health_Threshold");
}

function scr_Health_Threshold_adaptability(arg0 = true)
{
    var _k1 = 0.4;
    var _k2 = 0.1;
    
    if (arg0)
    {
        if (instance_exists(o_pass_skill_adaptability) && o_pass_skill_adaptability.is_open)
        {
            _k1 *= 0.75;
            _k2 *= 0.75;
        }
        
        if (scr_instance_exists_in_list(1169, o_player.buffs))
        {
            _k1 *= 0.7;
            _k2 *= 0.7;
        }
    }
    
    return [_k1, _k2];
}
