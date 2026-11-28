function scr_inventory_container_get_cell_by_coords(arg0, arg1, arg2, arg3)
{
    var _cell = -4;
    
    with (arg0)
    {
        with (itemsContainer)
        {
            with (ds_list_find_value_ext(guiChildrenList, arg1, -4))
            {
                if (scr_isInBoundsPoint(arg2, arg3, 0, 0, columns - 1, rows - 1))
                    _cell = ds_list_find_value_ext(guiChildrenList, (columns * arg3) + arg2, -4);
            }
        }
    }
    
    return _cell;
}
