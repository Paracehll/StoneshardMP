function scr_mpgridFindNearestFreeCell()
{
    var _grid = argument[0];
    var _cellX = argument[1];
    var _cellY = argument[2];
    var _gridWidth = (room_width div 26) - 1;
    var _gridHeight = (room_height div 26) - 1;
    var _freeCellX = -4;
    var _freeCellY = -4;
    
    if (instance_exists(o_player) && (_cellX >= 0 && _cellX <= _gridWidth) && (_cellY >= 0 && _cellY <= _gridHeight))
    {
        var _lineList = scr_bresenhams_line_get_list(o_player.x, o_player.y, _cellX * 26, _cellY * 26);
        var _lineListSize = ds_list_size(_lineList);
        var _found = false;
        var _i = _lineListSize - 1;
        
        while (_i >= 0)
        {
            var _x = ds_list_find_value(_lineList, _i - 1);
            var _y = ds_list_find_value(_lineList, _i);
            var _cell = astar_get_cell(_grid, _x, _y);
            
            if (_cell != -1 && !_found)
            {
                _freeCellX = _x;
                _freeCellY = _y;
                _found = true;
                break;
            }
            
            _i -= 2;
        }
        
        _lineList = __dsDebuggerListDestroy(_lineList);
    }
    
    return [_freeCellX, _freeCellY];
}
