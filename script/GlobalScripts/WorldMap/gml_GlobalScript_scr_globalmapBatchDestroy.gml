function scr_globalmapBatchDestroy()
{
    global.glmapBatchGridSnow = __dsDebuggerGridDestroy(global.glmapBatchGridSnow);
    global.glmapBatchGridSteppe = __dsDebuggerGridDestroy(global.glmapBatchGridSteppe);
    global.glmapBatchGridSea = __dsDebuggerGridDestroy(global.glmapBatchGridSea);
    global.glmapBatchGridWater = __dsDebuggerGridDestroy(global.glmapBatchGridWater);
    global.glmapBatchGridRoad = __dsDebuggerGridDestroy(global.glmapBatchGridRoad);
    global.glmapBatchGridTree = __dsDebuggerGridDestroy(global.glmapBatchGridTree);
    global.glmapBatchGridEncounter = __dsDebuggerGridDestroy(global.glmapBatchGridEncounter);
    global.glmapBatchGridSingleTree = __dsDebuggerGridDestroy(global.glmapBatchGridSingleTree);
    global.glmapBatchGridLight = __dsDebuggerGridDestroy(global.glmapBatchGridLight);
    global.glmapBatchGridBorders = __dsDebuggerGridDestroy(global.glmapBatchGridBorders);
    global.glmapBatchGridPaperSea = __dsDebuggerGridDestroy(global.glmapBatchGridPaperSea);
    global.glmapBatchGridPaperWater = __dsDebuggerGridDestroy(global.glmapBatchGridPaperWater);
    global.glmapBatchGridPaperRoad = __dsDebuggerGridDestroy(global.glmapBatchGridPaperRoad);
    global.glmapBatchGridPaperTree = __dsDebuggerGridDestroy(global.glmapBatchGridPaperTree);
    global.glmapBatchGridPaperEncounter = __dsDebuggerGridDestroy(global.glmapBatchGridPaperEncounter);
    global.glmapBatchGridPaperSingleTree = __dsDebuggerGridDestroy(global.glmapBatchGridPaperSingleTree);
}
