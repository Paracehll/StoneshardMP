if (bs_seed != -1)
    scr_bs_write();

if (bs_open && variable_global_exists("consoleEnabled"))
    global.consoleEnabled = bs_prev_console;

if (scr_bs_is_map(bs_kills))
    ds_map_destroy(bs_kills);

if (scr_bs_is_map(bs_prior))
    ds_map_destroy(bs_prior);

if (scr_bs_is_map(bs_skills))
    ds_map_destroy(bs_skills);

if (scr_bs_is_map(bs_cols))
    ds_map_destroy(bs_cols);

if (scr_bs_is_map(bs_track))
    ds_map_destroy(bs_track);

if (scr_bs_is_map(bs_rowof))
    ds_map_destroy(bs_rowof);

if (scr_bs_is_map(bs_objkey))
    ds_map_destroy(bs_objkey);

if (scr_bs_is_map(bs_static))
    ds_map_destroy(bs_static);

if (scr_bs_is_map(bs_pics))
    ds_map_destroy(bs_pics);

if (scr_bs_is_map(bs_sprdata))
    ds_map_destroy(bs_sprdata);

if (scr_bs_is_map(bs_skill_cache))
    ds_map_destroy(bs_skill_cache);

if (scr_bs_is_map(bs_skrow))
    ds_map_destroy(bs_skrow);

if (scr_bs_is_map(bs_skicons))
    ds_map_destroy(bs_skicons);

if (scr_bs_is_map(bs_skvals))
    ds_map_destroy(bs_skvals);
