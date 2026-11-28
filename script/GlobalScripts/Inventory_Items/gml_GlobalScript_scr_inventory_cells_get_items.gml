function scr_inventory_cells_get_items(arg0, arg1, arg2)
{
    var _cellOwner = scr_inventory_cell_get_owner(arg0);
    var _cellContainerIndex = scr_inventory_cell_get_container_index(arg0);
    var _cellColumn = arg0.column;
    var _cellRow = arg0.row;
    var _itemsArray = [];
    
    for (var _c = 0; _c < arg1; _c++)
    {
        for (var _r = 0; _r < arg2; _r++)
        {
            var _targetCell = scr_inventory_container_get_cell_by_coords(_cellOwner, _cellContainerIndex, _cellColumn + _c, _cellRow + _r);
            var _targetCellItemID = scr_inventory_cell_get_item_id(_targetCell);
            
            if (_targetCellItemID != -4 && scr_array_get_index(_itemsArray, _targetCellItemID) == -1)
                array_push(_itemsArray, _targetCellItemID);
        }
    }
    
    return _itemsArray;
}
