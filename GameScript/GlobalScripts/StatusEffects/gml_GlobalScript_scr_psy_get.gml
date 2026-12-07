function scr_psy_get(arg0, arg1 = false, arg2 = -1)
{
    with (o_player)
    {
        var _val = ds_map_find_value_ext(psyData, arg0, arg2);
        
        if (arg1)
            _val = math_round(_val);
        
        return _val;
    }
    
    return arg2;
}
