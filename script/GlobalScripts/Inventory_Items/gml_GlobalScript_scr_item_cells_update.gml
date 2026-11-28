function scr_item_cells_update(arg0, arg1)
{
    with (arg0)
    {
        if (instance_is(guiParent, 4767))
        {
            var _cell = guiParent;
            var _cellOwner = scr_inventory_cell_get_owner(_cell);
            var _cellContainerIndex = scr_inventory_cell_get_container_index(_cell);
            var _cellColumn = _cell.column;
            var _cellRow = _cell.row;
            
            for (var _c = 0; _c < cells_x; _c++)
            {
                for (var _r = 0; _r < cells_y; _r++)
                {
                    with (scr_inventory_container_get_cell_by_coords(_cellOwner, _cellContainerIndex, _cellColumn + _c, _cellRow + _r))
                    {
                        if (arg1)
                        {
                            if (scr_inventory_cell_get_item_id(id) == -4)
                                itemID = arg0;
                        }
                        else if (scr_inventory_cell_get_item_id(id) == arg0)
                        {
                            itemID = -4;
                        }
                    }
                }
            }
        }
    }
}
