event_user(14);

if (drag || edge || !enter)
    exit;

var _markID = scr_findNearestInstanceDepth(5474, global.guiMouseX, global.guiMouseY);
var _markObjectIndex = (_markID == -4) ? -4 : _markID.object_index;

if (scr_array_get_index(interactiveMarksArray, _markObjectIndex) != -1)
{
    if (markID != _markID)
    {
        markID = _markID;
        event_user(1);
        highlightGridX = -1;
        highlightGridY = -1;
        event_user(2);
    }
}
else
{
    var _mapOffsetX = guiParent.mapOffsetX;
    var _mapOffsetY = guiParent.mapOffsetY;
    var _mapScale = guiParent.mapScale;
    var _worldCell = 52 * _mapScale;
    var _gridX = floor(((_mapOffsetX + global.guiMouseX) - x) / _worldCell);
    var _gridY = floor(((_mapOffsetY + global.guiMouseY) - y) / _worldCell);
    
    if (highlightGridX != _gridX || highlightGridY != _gridY)
    {
        markID = -4;
        event_user(1);
        highlightGridX = _gridX;
        highlightGridY = _gridY;
        event_user(2);
    }
}
