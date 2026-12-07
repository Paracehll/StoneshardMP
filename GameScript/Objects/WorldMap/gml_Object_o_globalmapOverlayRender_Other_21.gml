exit;
event_inherited();
var _dayNightColor = guiParent.dayNightColor;
var _mapWidth = guiParent.mapWidth;
var _mapHeight = guiParent.mapHeight;
var _mapOffsetX = guiParent.mapOffsetX;
var _mapOffsetY = guiParent.mapOffsetY;
var _mapScale = guiParent.mapScale;
var _drawScale = _mapScale * surfaceScale;
var _worldCell = 52 * _mapScale;
var _startGridX = floor(_mapOffsetX / _worldCell);
var _startGridY = floor(_mapOffsetY / _worldCell);
var _endGridX = min(global.worldWidth, _startGridX + ceil(drawAreaWidth / _worldCell) + 1);
var _endGridY = min(global.worldHeight, _startGridY + ceil(drawAreaHeight / _worldCell) + 1);
var _gridOffsetX = _mapOffsetX - (_startGridX * _worldCell);
var _gridOffsetY = _mapOffsetY - (_startGridY * _worldCell);
var _caravanPath = o_globalmap.interactive.caravanPath;

if (_caravanPath != -1)
{
    var _caravanPathPointsCount = path_get_number(_caravanPath);
    
    for (var _i = 0; _i < _caravanPathPointsCount; _i++)
    {
        var _pointGridX = path_get_point_x(_caravanPath, _i);
        var _pointGridY = path_get_point_y(_caravanPath, _i);
        var _x = (((_pointGridX * _worldCell) + (_worldCell / 2)) - _mapOffsetX) * surfaceScale;
        var _y = (((_pointGridY * _worldCell) + (_worldCell / 2)) - _mapOffsetY) * surfaceScale;
        draw_sprite_ext(s_waypoint, 0, _x, _y, _drawScale, _drawScale, 0, c_red, 1);
    }
}
