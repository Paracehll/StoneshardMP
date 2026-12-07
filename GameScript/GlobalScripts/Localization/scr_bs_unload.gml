function scr_bs_unload()
{
    scr_bs_write();
    ds_map_clear(bs_kills);
    ds_map_clear(bs_skills);
    
    if (scr_bs_is_map(bs_prior))
        ds_map_clear(bs_prior);
    
    bs_import_seed = -1;
    bs_seed = -1;
    bs_dirty = false;
    bs_save_timer = 0;
    bs_data_ver++;
}
