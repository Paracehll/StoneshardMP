function scr_globalmapRumorExists(arg0, arg1)
{
    return (0 || global.playerGridX == -4) ? false : (scr_globaltile_get("RumorKey", arg0, arg1, "N/A") != "N/A");
}
