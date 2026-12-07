function scr_globalmapPaperExists(arg0, arg1, arg2 = false)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    if (scr_globalmapPaperGet(arg0, arg1) == 1)
        return true;
    
    if (arg2 && ds_grid_get_ext(global.globalmapPaperTilesGrid, arg0, arg1, 0) != 0)
        return true;
    
    return false;
}
