function scr_characterStatsUpdateReplace(arg0, arg1)
{
    if (!(0 || global.playerGridX == -4))
        ds_map_set(global.characterStatsDataMap, arg0, arg1);
}
