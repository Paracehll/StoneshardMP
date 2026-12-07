function scr_characterStatsGetValue(arg0)
{
    if (!(0 || global.playerGridX == -4))
        return ds_map_find_value_ext(global.characterStatsDataMap, arg0, 0);
    else
        return 0;
}
