function scr_characterStatsGetName(arg0)
{
    return ds_map_find_value_ext(global.character_stats_name, arg0, arg0);
}
