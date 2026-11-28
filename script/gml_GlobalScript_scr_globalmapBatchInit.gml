function scr_globalmapBatchInit()
{
    global.glmapBatchGridSnow = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridSnow, -4);
    global.glmapBatchGridSteppe = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridSteppe, -4);
    global.glmapBatchGridSea = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridSea, -4);
    global.glmapBatchGridWater = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridWater, -4);
    global.glmapBatchGridRoad = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridRoad, -4);
    global.glmapBatchGridTree = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridTree, -4);
    global.glmapBatchGridEncounter = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridEncounter, -4);
    global.glmapBatchGridSingleTree = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridSingleTree, -4);
    global.glmapBatchGridLight = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridLight, -4);
    global.glmapBatchGridBorders = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridBorders, -4);
    global.glmapBatchGridPaperSea = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridPaperSea, -4);
    global.glmapBatchGridPaperWater = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridPaperWater, -4);
    global.glmapBatchGridPaperRoad = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridPaperRoad, -4);
    global.glmapBatchGridPaperTree = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridPaperTree, -4);
    global.glmapBatchGridPaperEncounter = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridPaperEncounter, -4);
    global.glmapBatchGridPaperSingleTree = __dsDebuggerGridCreate(global.worldWidth, global.worldHeight);
    ds_grid_clear(global.glmapBatchGridPaperSingleTree, -4);
    global.glmapBatchArrayGround = [];
    global.glmapBatchArrayMountBottom = [];
    global.glmapBatchArrayMountTop = [];
    global.glmapBatchArrayPaperGround = [];
    global.glmapBatchArrayPaperMountBottom = [];
    global.glmapBatchArrayPaperMountTop = [];
}

function scr_globalmapBatchResize()
{
    var tl = global.border_tl;
    var dr = global.border_dr;
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridSnow);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridSteppe);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridSea);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridWater);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridRoad);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridTree);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridEncounter);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridSingleTree);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridLight);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridBorders);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridPaperSea);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridPaperWater);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridPaperRoad);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridPaperTree);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridPaperEncounter);
    ResizeGrid(tl.x, tl.y, dr.x, dr.y, global.glmapBatchGridPaperSingleTree);
}
