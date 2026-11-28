function scr_globalmapPaperGet(arg0, arg1)
{
    return (0 || global.playerGridX == -4) ? -4 : ds_grid_get_ext(global.globalmapPaperGrid, arg0, arg1);
}
