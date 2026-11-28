function scr_bs_can_use()
{
    if (!variable_global_exists("timeDataMap") || !variable_global_exists("seed") || !variable_global_exists("consoleEnabled"))
        return false;
    
    if (!instance_exists(o_player))
        return false;
    
    if (!is_real(global.timeDataMap) || global.timeDataMap < 0 || !ds_exists(global.timeDataMap, ds_type_map))
        return false;
    
    return is_numeric(global.seed);
}
