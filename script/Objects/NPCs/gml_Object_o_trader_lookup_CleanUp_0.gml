if (ds_exists(tl_tries, ds_type_map))
    ds_map_destroy(tl_tries);

if (ds_exists(tl_done, ds_type_map))
    ds_map_destroy(tl_done);

if (ds_exists(tl_restock_noted, ds_type_map))
    ds_map_destroy(tl_restock_noted);

if (variable_instance_exists(id, "tl_buyer_cache") && is_real(tl_buyer_cache) && ds_exists(tl_buyer_cache, ds_type_map))
    ds_map_destroy(tl_buyer_cache);

if (tl_open)
    global.consoleEnabled = tl_prev_console;

if (is_real(tl_table) && tl_table >= 0 && ds_exists(tl_table, ds_type_map))
    ds_map_destroy(tl_table);

if (variable_instance_exists(id, "tl_best_mem") && is_real(tl_best_mem) && tl_best_mem >= 0 && ds_exists(tl_best_mem, ds_type_map))
    ds_map_destroy(tl_best_mem);

if (variable_instance_exists(id, "tl_row_index") && is_real(tl_row_index) && tl_row_index >= 0 && ds_exists(tl_row_index, ds_type_map))
    ds_map_destroy(tl_row_index);

if (variable_instance_exists(id, "tl_bld_active"))
    scr_tl_rows_abort();
