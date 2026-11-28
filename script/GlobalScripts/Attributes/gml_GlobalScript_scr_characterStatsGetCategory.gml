function scr_characterStatsGetCategory(arg0)
{
    return ds_map_find_value_ext(global.character_stats_category, arg0, arg0);
}
