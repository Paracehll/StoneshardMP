function scr_tl_rows_check()
{
    if (!variable_global_exists("timeDataMap") || !variable_global_exists("playerGridX"))
        return false;
    
    if (global.playerGridX == -4 || !is_real(global.timeDataMap) || global.timeDataMap < 0 || !ds_exists(global.timeDataMap, ds_type_map))
        return false;
    
    var now = scr_timeGetTimestamp();
    var trading = instance_exists(o_trade_inventory);
    
    if (tl_hover_stamp < 0 || now < tl_hover_stamp || (now - tl_hover_stamp) >= 60 || tl_hover_trade != trading || !is_array(tl_hover_rows))
    {
        if (!is_array(tl_hover_rows))
            tl_hover_rows = [];
        
        tl_hover_stamp = now;
        tl_hover_trade = trading;
        
        if (tl_bld_active)
        {
            tl_bld_again = true;
            return false;
        }
        
        scr_tl_rows_begin();
        return true;
    }
    
    return false;
}
