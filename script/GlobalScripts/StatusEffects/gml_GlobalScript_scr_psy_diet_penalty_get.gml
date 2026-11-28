function scr_psy_diet_penalty_get(arg0, arg1 = 0)
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        return arg1;
    
    var _result = arg1;
    var _map = scr_psy_get("MoraleDietPenaltyMap", false, -1);
    
    if (_map != -1)
    {
        if (ds_map_exists(_map, arg0))
            _result = ds_map_find_value(_map, arg0);
    }
    
    return _result;
}
