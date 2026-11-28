function scr_globalmapPaperDestroy()
{
    global.globalmapPaperGrid = __dsDebuggerGridDestroy(global.globalmapPaperGrid);
    global.globalmapPaperTilesGrid = __dsDebuggerGridDestroy(global.globalmapPaperTilesGrid);
    global.globalmapPaperRegionsMap = __dsDebuggerMapDestroy(global.globalmapPaperRegionsMap);
}
