event_inherited();
var _mapOffsetX = guiParent.mapOffsetX;
var _mapOffsetY = guiParent.mapOffsetY;
var _mapScale = guiParent.mapScale;
var _worldCell = 52 * _mapScale;
var _worldCellAstar = _worldCell / 3;

if (coachmanPath != -1)
{
    with (coachmanPath)
    {
        var _gridPreviousX = -1;
        var _gridPreviousY = -1;
        var _gridPointsVisible = false;
        var _gridPreviousDiscovered = true;
        var _gridPreviousDiscoveredDistance = 0;
        
        for (var _i = 0; _i < pointsCount; _i++)
        {
            var _pointX = getPointX(_i);
            var _pointY = getPointY(_i);
            var _gridX = floor(_pointX / 3);
            var _gridY = floor(_pointY / 3);
            
            if (_gridX != _gridPreviousX || _gridY != _gridPreviousY)
            {
                _gridPointsVisible = scr_globalmapFogGet(_gridX, _gridY) == 1 || (ds_grid_get_ext(global.globalmapPaperTilesGrid, _gridX, _gridY) > 0 || scr_globalmapPaperGet(_gridX, _gridY) == 1);
                _gridPreviousX = _gridX;
                _gridPreviousY = _gridY;
            }
            
            if (_gridPointsVisible)
            {
                var _scale = (0.9 + (0.2 * cos((-current_time / 200) + (_i / 2)))) * _mapScale;
                draw_sprite_ext(s_waypoint, 0, (other.x + (_pointX * _worldCellAstar) + (_worldCellAstar / 2)) - _mapOffsetX, (other.y + (_pointY * _worldCellAstar) + (_worldCellAstar / 2)) - _mapOffsetY, _scale, _scale, 0, c_white, 1);
            }
        }
    }
}
