function scr_psy_cap_change(arg0, arg1, arg2, arg3)
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    var _accumValue = scr_psy_get(arg1);
    
    if (_accumValue < arg3)
    {
        var _delta = arg3 - _accumValue;
        var _final = min(arg2, _delta);
        scr_psy_change(arg0, _final, "cap_change_" + string(arg3));
        scr_psy_set(arg1, _accumValue + _final, "cap_change_" + string(arg3));
    }
}
