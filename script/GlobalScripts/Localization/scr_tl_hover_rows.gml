function scr_tl_hover_rows()
{
    var rows = [];
    
    if (!instance_exists(o_trader_lookup) || !variable_global_exists("timeDataMap") || !variable_global_exists("playerGridX"))
        return rows;
    
    if (global.playerGridX == -4 || !is_real(global.timeDataMap) || global.timeDataMap < 0 || !ds_exists(global.timeDataMap, ds_type_map))
        return rows;
    
    with (o_trader_lookup)
    {
        scr_tl_rows_check();
        
        if (is_array(tl_hover_rows))
            rows = tl_hover_rows;
    }
    
    return rows;
}
