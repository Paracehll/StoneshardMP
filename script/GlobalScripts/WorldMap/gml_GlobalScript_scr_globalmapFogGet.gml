function scr_globalmapFogGet(arg0, arg1)
{
    return (0 || global.playerGridX == -4) ? -4 : ds_grid_get_ext(global.globalmapFogGrid, arg0, arg1);
}
