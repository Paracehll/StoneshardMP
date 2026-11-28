function scr_characterStatsUpdateMin(arg0, arg1)
{
    if (!(0 || global.playerGridX == -4))
        ds_map_set(global.characterStatsDataMap, arg0, min(ds_map_find_value_ext(global.characterStatsDataMap, arg0, 0), arg1));
}
