function scr_globalmapFogExists(arg0, arg1, arg2 = false)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    if (scr_globalmapFogGet(arg0, arg1) == 1)
        return false;
    
    if (arg2 && ds_grid_get_ext(global.globalmapFogTilesGrid, arg0, arg1, 0) != 0)
        return false;
    
    return true;
}
