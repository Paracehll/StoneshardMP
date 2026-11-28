function scr_inventory_cells_are_valid(arg0, arg1)
{
    var _cellOwner = scr_inventory_cell_get_owner(arg0);
    var _cellContainerIndex = scr_inventory_cell_get_container_index(arg0);
    var _cellColumn = arg0.column;
    var _cellRow = arg0.row;
    var _areCellsValid = true;
    
    with (arg1)
    {
        for (var _c = 0; _c < cells_x; _c++)
        {
            for (var _r = 0; _r < cells_y; _r++)
            {
                var _targetCell = scr_inventory_container_get_cell_by_coords(_cellOwner, _cellContainerIndex, _cellColumn + _c, _cellRow + _r);
                
                if (_targetCell == -4 || !scr_item_can_add_to_container(scr_inventory_cell_get_type(_targetCell), arg1, false) || !scr_item_can_add_to_container(scr_inventory_cell_get_owner(_targetCell), arg1, true))
                {
                    _areCellsValid = false;
                    break;
                }
            }
            
            if (!_areCellsValid)
                break;
        }
    }
    
    return _areCellsValid;
}
