function scr_inventory_container_get_cell_by_index(arg0, arg1, arg2)
{
    var _cell = -4;
    
    with (arg0)
    {
        with (itemsContainer)
        {
            with (ds_list_find_value_ext(guiChildrenList, arg1, -4))
                _cell = ds_list_find_value_ext(guiChildrenList, arg2, -4);
        }
    }
    
    return _cell;
}
