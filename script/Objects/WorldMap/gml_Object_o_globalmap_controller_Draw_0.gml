var _startGridX = camera_get_view_x(global.cameraMain) div 52;
var _endGridX = _startGridX + (camera_get_view_width(global.cameraMain) div 52) + 2;
var _startGridY = camera_get_view_y(global.cameraMain) div 52;
var _endGridY = _startGridY + (camera_get_view_height(global.cameraMain) div 52) + 2;
_endGridX = clamp(_endGridX, 0, global.worldWidth);
_endGridY = clamp(_endGridY, 0, global.worldHeight);
_startGridX = clamp(_startGridX, 0, global.worldWidth);
_startGridY = clamp(_startGridY, 0, global.worldHeight);
var _mountX = _startGridX;
var _mountY = _startGridY;

if (global.globalMapInit)
{
    scr_globalmapBatchDrawGrid(global.glmapBatchGridSnow, _startGridX, _startGridY, _endGridX, _endGridY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridSteppe, _startGridX, _startGridY, _endGridX, _endGridY);
    scr_globalmapBatchDrawArray(global.glmapBatchArrayGround, _startGridX, _startGridY, _endGridX, _endGridY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridSea, _startGridX, _startGridY, _endGridX, _endGridY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridWater, _startGridX, _startGridY, _endGridX, _endGridY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridRoad, _startGridX, _startGridY, _endGridX, _endGridY);
    scr_globalmapBatchDrawArray(global.glmapBatchArrayMountBottom, _mountX, _mountY, _endGridX, _endGridY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridTree, _startGridX, _startGridY, _endGridX, _endGridY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridEncounter, _startGridX, _startGridY, _endGridX, _endGridY);
    scr_globalmapBatchDrawGrid(global.glmapBatchGridSingleTree, _startGridX, _startGridY, _endGridX, _endGridY);
    scr_globalmapBatchDrawArray(global.glmapBatchArrayMountTop, _mountX, _mountY, _endGridX, _endGridY);
}
