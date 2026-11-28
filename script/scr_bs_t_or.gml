function scr_bs_t_or(arg0, arg1)
{
    var key = string(arg0);
    var txt = scr_bs_t(key);
    
    if (variable_global_exists("bs_i18n_map") && scr_bs_is_map(global.bs_i18n_map) && ds_map_exists(global.bs_i18n_map, key))
        return txt;
    
    return arg1;
}
