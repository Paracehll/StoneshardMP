function scr_painlimit(arg0 = false, arg1 = 0)
{
    var miss_hp_percent = ((max_hp - (HP - arg1)) / max_hp) * 100;
    var _inv_pain = 0;
    
    if (arg0)
        _inv_pain = scr_inv_param("Pain_Limit");
    
    Pain_Limit = max(25 + (0.75 * miss_hp_percent) + scr_buff_param("Pain_Limit") + _inv_pain);
    Pain_Limit = clamp(Pain_Limit, Pain_Limit, 100);
}
