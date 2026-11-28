function scr_tl_rows_abort()
{
    if (is_real(tl_bld_seen_data) && tl_bld_seen_data >= 0 && ds_exists(tl_bld_seen_data, ds_type_map))
        ds_map_destroy(tl_bld_seen_data);
    
    if (is_real(tl_bld_seen_obj) && tl_bld_seen_obj >= 0 && ds_exists(tl_bld_seen_obj, ds_type_map))
        ds_map_destroy(tl_bld_seen_obj);
    
    if (is_real(tl_bld_index) && tl_bld_index >= 0 && ds_exists(tl_bld_index, ds_type_map))
        ds_map_destroy(tl_bld_index);
    
    tl_bld_seen_data = -1;
    tl_bld_seen_obj = -1;
    tl_bld_index = -1;
    tl_bld_active = false;
    tl_bld_again = false;
    tl_bld_lockeys = [];
    tl_bld_npcs = [];
    tl_bld_tkeys = [];
    tl_bld_rows = [];
    tl_bld_li = 0;
    tl_bld_ni = 0;
    tl_bld_ti = 0;
    tl_bld_count = 0;
    tl_bld_npc_count = 0;
    return 0;
}
