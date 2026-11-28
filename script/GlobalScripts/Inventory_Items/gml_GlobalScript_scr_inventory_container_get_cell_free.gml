function scr_inventory_container_get_cell_free(arg0, arg1 = id, arg2 = true)
{
    var _cell = -4;
    
    with (arg1)
    {
        var _cellsContainerOwner = arg0.owner;
        var _cellsContainerIndex = arg0.index;
        var _cellsContainerSize = scr_inventory_container_get_size(_cellsContainerOwner, _cellsContainerIndex);
        var _cellsContainerColumns = _cellsContainerSize[0];
        var _cellsContainerRows = _cellsContainerSize[1];
        
        if (arg2)
        {
            for (var _c = 0; _c < _cellsContainerColumns; _c++)
            {
                for (var _r = 0; _r < _cellsContainerRows; _r++)
                {
                    if (scr_isInBounds(_c, _r, cells_x, cells_y, 0, 0, _cellsContainerColumns - cells_x, _cellsContainerRows - cells_y))
                    {
                        var _targetCell = scr_inventory_container_get_cell_by_coords(_cellsContainerOwner, _cellsContainerIndex, _c, _r);
                        var _itemsArray = scr_inventory_cells_get_items(_targetCell, cells_x, cells_y);
                        
                        if (array_length(_itemsArray) == 0)
                        {
                            _cell = _targetCell;
                            break;
                        }
                    }
                }
                
                if (_cell != -4)
                    break;
            }
        }
        else
        {
            for (var _r = 0; _r < _cellsContainerRows; _r++)
            {
                for (var _c = 0; _c < _cellsContainerColumns; _c++)
                {
                    if (scr_isInBounds(_c, _r, cells_x, cells_y, 0, 0, _cellsContainerColumns - cells_x, _cellsContainerRows - cells_y))
                    {
                        var _targetCell = scr_inventory_container_get_cell_by_coords(_cellsContainerOwner, _cellsContainerIndex, _c, _r);
                        var _itemsArray = scr_inventory_cells_get_items(_targetCell, cells_x, cells_y);
                        
                        if (array_length(_itemsArray) == 0)
                        {
                            _cell = _targetCell;
                            break;
                        }
                    }
                }
                
                if (_cell != -4)
                    break;
            }
        }
    }
    
    return _cell;
}
