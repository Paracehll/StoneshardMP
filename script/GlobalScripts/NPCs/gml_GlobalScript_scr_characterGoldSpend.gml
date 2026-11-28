function scr_characterGoldSpend(arg0, arg1)
{
    if (!(0 || global.playerGridX == -4))
    {
        scr_characterStatsUpdateAdd("spent", arg1);
        scr_characterStatsUpdateAdd(arg0, arg1);
    }
}
