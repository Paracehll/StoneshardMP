function scr_tl_rows_begin()
{
    var t0 = get_timer();
    scr_tl_rows_abort();
    
    if (!(is_real(tl_table) && tl_table >= 0 && ds_exists(tl_table, ds_type_map)))
        tl_table = scr_tl_table_load();
    
    var traderTable = -1;
    
    if (is_real(tl_table) && tl_table >= 0 && ds_exists(tl_table, ds_type_map))
    {
        traderTable = ds_map_find_value(tl_table, "traders");
        
        if (is_undefined(traderTable) || !is_real(traderTable) || !ds_exists(traderTable, ds_type_map))
            traderTable = -1;
    }
    
    tl_bld_table = traderTable;
    tl_bld_seen_data = ds_map_create();
    tl_bld_seen_obj = ds_map_create();
    tl_bld_index = ds_map_create();
    tl_bld_tdm = variable_global_exists("timeDataMap") ? global.timeDataMap : -4;
    var n = 0;
    
    if (variable_global_exists("locationMap") && is_real(global.locationMap) && global.locationMap >= 0 && ds_exists(global.locationMap, ds_type_map))
    {
        var locKey = ds_map_find_first(global.locationMap);
        
        while (!is_undefined(locKey))
        {
            tl_bld_lockeys[n] = locKey;
            n++;
            locKey = ds_map_find_next(global.locationMap, locKey);
        }
    }
    
    n = 0;
    
    if (traderTable != -1)
    {
        var objKey = ds_map_find_first(traderTable);
        
        while (!is_undefined(objKey))
        {
            tl_bld_tkeys[n] = objKey;
            n++;
            objKey = ds_map_find_next(traderTable, objKey);
        }
    }
    
    tl_bld_active = true;
    tl_bld_frames = 0;
    tl_bld_time = get_timer() - t0;
    return 1;
}
