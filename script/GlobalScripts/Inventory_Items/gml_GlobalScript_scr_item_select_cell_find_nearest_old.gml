function scr_item_select_cell_find_nearest_old(arg0, arg1)
{
    var _cell = -4;
    var _itemWidth = sprite_width;
    var _itemHeight = sprite_height;
    var _itemCells = cells;
    var _meetingList = __dsDebuggerListCreate();
    var _meetingListSize = collision_rectangle_list(arg0 - 13, arg1 - 13, (arg0 - 13) + _itemWidth, (arg1 - 13) + _itemHeight, o_inv_cell, false, false, _meetingList, true);
    
    if (_meetingListSize >= _itemCells)
    {
        var _distanceMin = 999999;
        var _distanceTarget = 999999;
        
        for (var _i = 0; _i < _meetingListSize; _i++)
        {
            with (ds_list_find_value(_meetingList, _i))
            {
                _distanceTarget = point_distance(arg0, arg1, x, y);
                
                if (_distanceTarget < _distanceMin)
                {
                    _distanceMin = _distanceTarget;
                    _cell = id;
                }
            }
        }
        
        __dsDebuggerListClear(_meetingList);
        
        if (_cell != -4)
        {
            var _cellX = _cell.x;
            var _cellY = _cell.y;
            var _cellContainerIndex = scr_inventory_cell_get_container_index(_cell);
            _meetingListSize = collision_rectangle_list(_cellX, _cellY, _cellX + _itemWidth, _cellY + _itemHeight, o_inv_cell, false, false, _meetingList, false);
            
            if (_meetingListSize == _itemCells)
            {
                for (var _i = 0; _i < _meetingListSize; _i++)
                {
                    with (ds_list_find_value(_meetingList, _i))
                    {
                        if (_cellContainerIndex != scr_inventory_cell_get_container_index(id))
                            _cell = -4;
                    }
                    
                    if (_cell == -4)
                        break;
                }
                
                if (_cell != -4)
                {
                    var _hasVisible = false;
                    
                    for (var _i = 0; _i < _meetingListSize; _i++)
                    {
                        with (ds_list_find_value(_meetingList, _i))
                            _hasVisible = !guiVisibility || visible;
                        
                        if (_hasVisible)
                            break;
                    }
                    
                    if (!_hasVisible)
                        _cell = -4;
                }
            }
            else
            {
                _cell = -4;
            }
        }
    }
    
    _meetingList = __dsDebuggerListDestroy(_meetingList);
    return _cell;
}
