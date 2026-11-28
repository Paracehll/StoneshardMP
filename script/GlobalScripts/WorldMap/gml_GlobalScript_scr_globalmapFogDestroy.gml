function scr_globalmapFogDestroy()
{
    global.globalmapFogGrid = __dsDebuggerGridDestroy(global.globalmapFogGrid);
    global.globalmapFogTilesGrid = __dsDebuggerGridDestroy(global.globalmapFogTilesGrid);
}
