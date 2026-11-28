function scr_globaltile_seed_get(arg0, arg1 = global.playerGridX, arg2 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return -4;
    else
        return scr_globaltile_get(arg0, arg1, arg2, -1, global.globaltile_lookup_save);
}
