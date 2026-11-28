function scr_bs_sync()
{
    if (!scr_bs_can_use())
        return false;
    
    var curSeed = global.seed;
    
    if (bs_seed != -1 && bs_seed == curSeed)
        return true;
    
    if (bs_seed != -1)
        scr_bs_unload();
    
    ds_map_clear(bs_kills);
    ds_map_clear(bs_skills);
    bs_seed = curSeed;
    
    if (!scr_bs_read(scr_bs_path(curSeed, false)))
    {
        ds_map_clear(bs_kills);
        ds_map_clear(bs_skills);
        scr_bs_read(scr_bs_path(curSeed, true));
    }
    
    bs_dirty = false;
    bs_save_timer = 0;
    bs_data_ver++;
    return true;
}
