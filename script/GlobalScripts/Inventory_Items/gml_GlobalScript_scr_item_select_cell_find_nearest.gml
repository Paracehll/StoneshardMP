function scr_item_select_cell_find_nearest(arg0, arg1)
{
    var _cell = -4;
    var _meetingCenterX = arg0 + (sprite_width / 2);
    var _meetingCenterY = arg1 + (sprite_height / 2);
    var _containerOnMouse = scr_findNearestInstanceDepthExt(_meetingCenterX, _meetingCenterY, 4018, 2910, [], [4768, 8074, 4767]);
    
    if (_containerOnMouse != -4)
    {
        var _containerOwner = _containerOnMouse.owner;
        var _containerIndex = _containerOnMouse.index;
        var _containerSize = scr_inventory_container_get_size(_containerOwner, _containerIndex);
        var _cellContainerColumns = _containerSize[0];
        var _cellContainerRows = _containerSize[1];
        
        if (_cellContainerColumns >= cells_x && _cellContainerRows >= cells_y)
        {
            var _cellTopLeft = scr_inventory_container_get_cell_by_coords(_containerOwner, _containerIndex, 0, 0);
            var _cellTargetColumn = clamp(math_round((arg0 - _cellTopLeft.x) / 27), 0, _cellContainerColumns - cells_x);
            var _cellTargetRow = clamp(math_round((arg1 - _cellTopLeft.y) / 27), 0, _cellContainerRows - cells_y);
            var _cellTarget = scr_inventory_container_get_cell_by_coords(_containerOwner, _containerIndex, _cellTargetColumn, _cellTargetRow);
            var _cellsAreVisible = false;
            
            for (var _c = 0; _c < cells_x; _c++)
            {
                for (var _r = 0; _r < cells_y; _r++)
                {
                    with (scr_inventory_container_get_cell_by_coords(_containerOwner, _containerIndex, _cellTargetColumn + _c, _cellTargetRow + _r))
                        _cellsAreVisible = visible || !guiVisibility;
                    
                    if (_cellsAreVisible)
                    {
                        _cell = _cellTarget;
                        break;
                    }
                }
                
                if (_cellsAreVisible)
                    break;
            }
        }
    }
    
    return _cell;
}
